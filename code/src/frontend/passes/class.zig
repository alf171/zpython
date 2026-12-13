const std = @import("std");
const ArrayList = std.ArrayList;
const Program = @import("common").program.Program;
const Function = @import("common").function.Function;
const Instruction = @import("common").mir.Instruction;
const TypedOperand = @import("common").alloc.TypedOperand;
const Method = @import("common").class.Method;

pub const ResolvedOperator = struct {
    method: *Method,
    arguments: ArrayList(TypedOperand),
};

pub fn lowerCalls(program: *Program, alloc: std.mem.Allocator) !void {
    try lowerCall(program, &program.main, false, alloc);
    for (program.functions.items) |*function| {
        try lowerCall(program, function, false, alloc);
    }
}

pub fn lowerOperators(program: *Program, alloc: std.mem.Allocator) !void {
    try lowerCall(program, &program.main, true, alloc);
    for (program.functions.items) |*function| {
        try lowerCall(program, function, true, alloc);
    }
}

fn lowerCall(program: *Program, function: *Function, operator_only: bool, alloc: std.mem.Allocator) !void {
    for (function.blocks.items) |*block| {
        var new_instructions: ArrayList(Instruction) = .empty;
        try new_instructions.ensureTotalCapacity(alloc, block.instructions.items.len);
        errdefer new_instructions.deinit(alloc);
        for (block.instructions.items) |*instruction| {
            const is_operator = (instruction.* == .lir and instruction.*.lir == .binop);
            if (is_operator != operator_only) {
                try new_instructions.append(alloc, instruction.*);
                continue;
            }
            switch (instruction.*) {
                // instance <- Class(*args)
                // :becomes:
                // instance <- class_alloc()
                // class.__init__(instance, *args)
                .class_init => |ci| {
                    const class = &program.classes.items[ci.class_id];
                    const method = class.kind.record.findMethod("__init__") orelse {
                        return error.CantFindInit;
                    };
                    // after generics, this will become malloc
                    // we dont know size until after generics
                    try new_instructions.append(alloc, .{ .class_alloc = .{
                        .dst = try ci.dst.clone(alloc),
                    } });
                    // call __init__
                    var new_function_args: ArrayList(TypedOperand) = .empty;
                    try new_function_args.append(alloc, try ci.dst.clone(alloc));
                    for (ci.args) |arg| {
                        try new_function_args.append(
                            alloc,
                            try arg.clone(alloc),
                        );
                    }
                    try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                        .dst = null,
                        .callee = .{
                            .direct = try alloc.dupe(u8, method.function_label),
                        },
                        .args = try new_function_args.toOwnedSlice(alloc),
                    } } });
                    instruction.deinit(alloc);
                },
                // dst <- src[index]
                // :becomes:
                // call __getitem__(self, attr)
                .subscript => |s| {
                    const t = program.type_store.get(s.src.type);
                    if (t != .instance) {
                        try new_instructions.append(alloc, instruction.*);
                        continue;
                    }

                    const class = &program.classes.items[t.instance.class_id];

                    const method = class.kind.record.findMethod("__getitem__") orelse {
                        return error.CantFindBuiltin;
                    };

                    var arguments = try alloc.alloc(TypedOperand, 2);
                    errdefer {
                        for (arguments) |*arg| {
                            arg.deinit(alloc);
                        }
                    }
                    arguments[0] = try s.src.clone(alloc);
                    arguments[1] = try s.index.clone(alloc);

                    try new_instructions.append(alloc, .{ .lir = .{
                        .function_call = .{
                            .dst = try s.dst.clone(alloc),
                            .callee = .{
                                .direct = try alloc.dupe(u8, method.function_label),
                            },
                            .args = arguments,
                        },
                    } });
                    instruction.deinit(alloc);
                },
                .subscript_store => |ss| {
                    const t = program.type_store.get(ss.target.type);
                    if (t != .instance) {
                        try new_instructions.append(alloc, instruction.*);
                        continue;
                    }

                    const class = &program.classes.items[t.instance.class_id];

                    const method = class.kind.record.findMethod("__setitem__") orelse {
                        return error.CantFindBuiltin;
                    };

                    var arguments = try alloc.alloc(TypedOperand, 3);
                    errdefer {
                        for (arguments) |*arg| {
                            arg.deinit(alloc);
                        }
                    }
                    arguments[0] = try ss.target.clone(alloc);
                    arguments[1] = try ss.index.clone(alloc);
                    arguments[2] = switch (ss.src) {
                        .top => |top| try top.clone(alloc),
                        .constant => |c| blk: {
                            const tmp: TypedOperand = .{
                                .operand = function.nextTemp(),
                                .type = try program.type_store.intern(c.toType(), alloc),
                            };
                            try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                                .dst = tmp,
                                .src = .{ .constant = c },
                            } } });
                            break :blk tmp;
                        },
                    };

                    try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                        .dst = null,
                        .callee = .{
                            .direct = try alloc.dupe(u8, method.function_label),
                        },
                        .args = arguments,
                    } } });
                    instruction.deinit(alloc);
                },
                .len => |l| {
                    const t = program.type_store.get(l.src.type);
                    if (t != .instance) {
                        try new_instructions.append(alloc, instruction.*);
                        continue;
                    }

                    const class = &program.classes.items[t.instance.class_id];

                    const method = class.kind.record.findMethod("__len__") orelse {
                        return error.CantFindBuiltin;
                    };

                    var arguments = try alloc.alloc(TypedOperand, 1);
                    errdefer {
                        for (arguments) |*arg| {
                            arg.deinit(alloc);
                        }
                    }
                    arguments[0] = try l.src.clone(alloc);

                    try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                        .dst = try l.dst.clone(alloc),
                        .callee = .{
                            .direct = try alloc.dupe(u8, method.function_label),
                        },
                        .args = arguments,
                    } } });
                    instruction.deinit(alloc);
                },
                .lir => |lir| switch (lir) {
                    .binop => |bop| {
                        const lhs_type = program.type_store.get(bop.lhs.type);
                        const rhs_type = program.type_store.get(bop.rhs.type);
                        if (lhs_type != .instance and rhs_type != .instance) {
                            try new_instructions.append(alloc, instruction.*);
                            continue;
                        }
                        const op_candidate = switch (bop.op) {
                            .bop => |b| b.operatorCandidates(),
                            .cmp => |cmp| cmp.operatorCandidates(),
                        };
                        // rhs can be an instance too, for example __radd__
                        var resolved: ?ResolvedOperator = blk: {
                            for (op_candidate) |canadidate| {
                                const receiver = switch (canadidate.receiver) {
                                    .lhs => bop.lhs,
                                    .rhs => bop.rhs,
                                };
                                const argument = switch (canadidate.receiver) {
                                    .lhs => bop.rhs,
                                    .rhs => bop.lhs,
                                };
                                const instance = switch (program.type_store.get(receiver.type)) {
                                    .instance => |inst| inst,
                                    else => continue,
                                };
                                const class = &program.classes.items[instance.class_id];
                                switch (class.kind) {
                                    .@"enum" => continue,
                                    else => {},
                                }
                                const method = class.kind.record.findMethod(canadidate.method) orelse {
                                    continue;
                                };
                                var arguments: ArrayList(TypedOperand) = .empty;
                                errdefer {
                                    //     for (arguments.items) |*arg| {
                                    //         arg.type.deinit(alloc);
                                    //     }
                                    arguments.deinit(alloc);
                                }

                                // replace + with __add__(self, other)
                                try arguments.append(alloc, try receiver.clone(alloc));
                                try arguments.append(alloc, try argument.clone(alloc));
                                break :blk .{
                                    .method = method,
                                    .arguments = arguments,
                                };
                            }
                            break :blk null;
                        };
                        if (resolved == null) {
                            try new_instructions.append(alloc, instruction.*);
                            continue;
                        }
                        const negate = bop.op == .cmp and bop.op.cmp == .not_contains;
                        const call_dst: TypedOperand = if (negate)
                            .{
                                .operand = function.nextTemp(),
                                .type = try program.type_store.intern(.bool, alloc),
                            }
                        else
                            try bop.dst.clone(alloc);

                        try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                            .dst = call_dst,
                            .callee = .{
                                .direct = try alloc.dupe(u8, resolved.?.method.function_label),
                            },
                            .args = try resolved.?.arguments.toOwnedSlice(alloc),
                        } } });
                        // not_contains shares __contains__ with a negation
                        if (negate) {
                            try new_instructions.append(alloc, .{
                                .lir = .{ .select = .{
                                    .dst = try bop.dst.clone(alloc),
                                    .condition = try call_dst.clone(alloc),
                                    .if_value = .{ .constant = .{ .bool = false } },
                                    .else_value = .{ .constant = .{ .bool = true } },
                                } },
                            });
                        }

                        instruction.deinit(alloc);
                    },
                    .unaryop => |uop| {
                        const t = program.type_store.get(uop.src.type);
                        if (t != .instance) {
                            try new_instructions.append(alloc, instruction.*);
                            continue;
                        }

                        const builtin = uop.op.toClassBuiltin();
                        if (builtin == null) {
                            try new_instructions.append(alloc, instruction.*);
                            continue;
                        }
                        const class = &program.classes.items[t.instance.class_id];
                        const method = class.kind.record.findMethod(builtin.?) orelse {
                            return error.MissingUnaryOp;
                        };
                        try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                            .dst = try uop.dst.clone(alloc),
                            .callee = .{ .direct = try alloc.dupe(u8, method.function_label) },
                            .args = try alloc.dupe(TypedOperand, &.{try uop.src.clone(alloc)}),
                        } } });
                        instruction.deinit(alloc);
                    },
                    else => try new_instructions.append(alloc, instruction.*),
                },
                else => try new_instructions.append(alloc, instruction.*),
            }
        }
        block.instructions.deinit(alloc);
        block.instructions = new_instructions;
    }
}

pub fn lowerStorage(program: *Program, alloc: std.mem.Allocator) !void {
    try lowerStorageFunction(program, &program.main, alloc);
    for (program.functions.items) |*function| {
        try lowerStorageFunction(program, function, alloc);
    }
}

fn lowerStorageFunction(program: *Program, function: *Function, alloc: std.mem.Allocator) !void {
    for (function.blocks.items) |*block| {
        var new_instructions: ArrayList(Instruction) = .empty;
        try new_instructions.ensureTotalCapacity(alloc, block.instructions.items.len);
        errdefer new_instructions.deinit(alloc);
        for (block.instructions.items) |*instruction| {
            switch (instruction.*) {
                // dst <- class_alloc()
                // :becomes:
                // dst <- malloc(dst.size)
                .class_alloc => |ca| {
                    const dst_type = program.type_store.get(ca.dst.type);
                    std.debug.assert(dst_type == .instance);
                    const instance = dst_type.instance;
                    const class = &program.classes.items[instance.class_id];
                    // malloc
                    const size_temp = function.nextTemp();
                    const size = try class.kind.record.resolveOffset(instance, class.kind.record.fields.items.len, program, alloc);
                    try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                        .dst = .{
                            .operand = size_temp,
                            .type = try program.type_store.intern(.i64, alloc),
                        },
                        .src = .{ .constant = .{ .i64 = @intCast(size) } },
                    } } });
                    const args = try alloc.dupe(TypedOperand, &.{
                        .{
                            .operand = size_temp,
                            .type = try program.type_store.intern(.i64, alloc),
                        },
                    });
                    try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                        .dst = try ca.dst.clone(alloc),
                        .callee = .{
                            .direct = try alloc.dupe(u8, "arena_malloc"),
                        },
                        .args = args,
                    } } });
                    instruction.deinit(alloc);
                },
                // self.attr = attr
                // :becomes:
                // store_at_addr(self + attr_offset, attr)
                .field_store => |fs| {
                    const instance_type = program.type_store.get(fs.instance.type);
                    std.debug.assert(instance_type == .instance);
                    const instance = instance_type.instance;
                    const class = &program.classes.items[instance.class_id];
                    const offset = try class.kind.record.resolveOffset(instance, fs.field_index, program, alloc);
                    try new_instructions.append(alloc, .{ .lir = .{
                        .store_offset = .{
                            .dst = try fs.instance.clone(alloc),
                            .offset = .{ .constant = .{ .i64 = @intCast(offset) } },
                            .src = try fs.src.clone(alloc),
                        },
                    } });
                    instruction.deinit(alloc);
                },
                // self.field
                .field_load => |fl| {
                    const instance_type = program.type_store.get(fl.instance.type);
                    std.debug.assert(instance_type == .instance);
                    const instance = instance_type.instance;
                    const class = &program.classes.items[instance.class_id];
                    const offset = try class.kind.record.resolveOffset(instance, fl.field_index, program, alloc);
                    try new_instructions.append(alloc, .{ .lir = .{
                        .load_offset = .{
                            .dst = try fl.dst.clone(alloc),
                            .offset = .{
                                .constant = .{ .i64 = @intCast(offset) },
                            },
                            .src = try fl.instance.clone(alloc),
                        },
                    } });
                    instruction.deinit(alloc);
                },
                .instrinsic_call => |ic| {
                    if (ic.op != .atoi) {
                        try new_instructions.append(alloc, instruction.*);
                        continue;
                    }
                    const arg_type = program.type_store.get(ic.args[0].type);
                    if (arg_type != .instance) {
                        try new_instructions.append(alloc, instruction.*);
                        continue;
                    }
                    const instance = arg_type.instance;
                    const class = &program.classes.items[instance.class_id];
                    const method = class.kind.record.findMethod("__atoi__") orelse {
                        return error.CantFindBuiltin;
                    };
                    const label = try alloc.dupe(u8, method.function_label);
                    try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                        .dst = ic.dst,
                        .callee = .{ .direct = label },
                        .args = ic.args,
                    } } });
                },
                else => try new_instructions.append(alloc, instruction.*),
            }
        }
        block.instructions.deinit(alloc);
        block.instructions = new_instructions;
    }
}
