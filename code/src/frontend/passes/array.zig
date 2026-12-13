const std = @import("std");
const HashMap = std.AutoHashMap;
const Operand = @import("common").alloc.Operand;
const SubscriptStore = @import("common").mir.SubscriptStore;
const ValueRef = @import("common").ir.ValueRef;
const TypedOperand = @import("common").alloc.TypedOperand;
const TypeStore = @import("common").types.TypeStore;
const Function = @import("common").function.Function;
const Program = @import("common").program.Program;
const Instruction = @import("common").mir.Instruction;

/// calls malloc and handles layoff buisness logic like size being the first elem
pub fn rewrite(program: *Program, alloc: std.mem.Allocator) !void {
    try rewriteFunction(&program.main, &program.type_store, alloc);
    for (program.functions.items) |*function| {
        try rewriteFunction(function, &program.type_store, alloc);
    }
}

fn rewriteFunction(function: *Function, type_store: *TypeStore, alloc: std.mem.Allocator) !void {
    for (function.blocks.items) |*block| {
        var new_instructions: std.ArrayList(Instruction) = .empty;
        try new_instructions.ensureTotalCapacity(alloc, block.instructions.items.len);
        errdefer new_instructions.deinit(alloc);

        for (block.instructions.items) |*instruction| {
            switch (instruction.*) {
                // HACK: do this in a diff pass
                .size_of => |so| {
                    const bytes = try so.operand_type.sizeOfType(type_store.*);
                    try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                        .dst = try so.dst.clone(alloc),
                        .src = .{ .constant = .{ .i64 = @intCast(bytes) } },
                    } } });
                },
                .array_alloc => |aa| {
                    const dst_type = type_store.get(aa.dst.type);
                    const elem_type = dst_type.getElementType(type_store.*);
                    const elem_size: TypedOperand = .{
                        .operand = function.nextTemp(),
                        .type = try type_store.intern(.i64, alloc),
                    };
                    try new_instructions.append(alloc, .{ .lir = .{
                        .move = .{
                            .dst = elem_size,
                            .src = .{ .constant = .{ .i64 = @intCast(try elem_type.sizeOfType(type_store.*)) } },
                        },
                    } });
                    const array_size: TypedOperand = .{
                        .operand = function.nextTemp(),
                        .type = try type_store.intern(.i64, alloc),
                    };
                    try new_instructions.append(alloc, .{ .lir = .{ .binop = .{
                        .dst = array_size,
                        .op = .{ .bop = .mul },
                        .lhs = try aa.len.clone(alloc),
                        .rhs = try elem_size.clone(alloc),
                    } } });
                    const byte_count: TypedOperand = .{
                        .operand = function.nextTemp(),
                        .type = try type_store.intern(.i64, alloc),
                    };
                    const eight: TypedOperand = .{
                        .operand = function.nextTemp(),
                        .type = try type_store.intern(.i64, alloc),
                    };
                    try new_instructions.append(alloc, .{ .lir = .{
                        .move = .{
                            .dst = eight,
                            .src = .{ .constant = .{ .i64 = 8 } },
                        },
                    } });
                    try new_instructions.append(alloc, .{ .lir = .{ .binop = .{
                        .dst = byte_count,
                        .op = .{ .bop = .add },
                        .lhs = try eight.clone(alloc),
                        .rhs = try array_size.clone(alloc),
                    } } });
                    // 8 + aa.elements.len * try elem_type.sizeOfType();
                    const byte_count_ref: ValueRef = .{ .top = try byte_count.clone(alloc) };
                    const array_length_ref: ValueRef = .{ .top = try aa.len.clone(alloc) };
                    try lowerArrayAlloc(
                        function,
                        aa.dst,
                        byte_count_ref,
                        array_length_ref,
                        &new_instructions,
                        type_store,
                        alloc,
                    );
                    instruction.deinit(alloc);
                },
                .array_literal => |ll| {
                    const dst_type = type_store.get(ll.dst.type);
                    const elem_type = dst_type.getElementType(type_store.*);
                    const byte_count = 8 + ll.elements.len * try elem_type.sizeOfType(type_store.*);
                    const byte_count_ref: ValueRef = .{ .constant = .{ .i64 = @intCast(byte_count) } };
                    const array_length_ref: ValueRef = .{ .constant = .{ .i64 = @intCast(ll.elements.len) } };
                    try lowerArrayAlloc(
                        function,
                        ll.dst,
                        byte_count_ref,
                        array_length_ref,
                        &new_instructions,
                        type_store,
                        alloc,
                    );
                    // store elements
                    for (ll.elements, 0..) |elem, i| {
                        const src: ValueRef = switch (elem) {
                            .constant => |c| blk: {
                                break :blk .{ .constant = c };
                            },
                            .top => |top| blk: {
                                const src: TypedOperand = .{
                                    .operand = function.nextTemp(),
                                    .type = top.type,
                                };
                                try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                                    .dst = src,
                                    .src = .{ .top = try top.clone(alloc) },
                                } } });
                                break :blk .{ .top = src };
                            },
                        };
                        const index: TypedOperand = .{
                            .operand = function.nextTemp(),
                            .type = try type_store.intern(.i64, alloc),
                        };
                        try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                            .dst = index,
                            .src = .{ .constant = .{ .i64 = @intCast(i) } },
                        } } });
                        try rewriteAllocStore(function, .{
                            .target = ll.dst,
                            .index = index,
                            .src = src,
                        }, &new_instructions, type_store, alloc);
                    }
                    instruction.deinit(alloc);
                },
                .subscript_store => |ss| {
                    const target_type = type_store.get(ss.target.type);
                    if (target_type != .array and target_type != .lds_ptr) {
                        try new_instructions.append(alloc, instruction.*);
                        continue;
                    }
                    try rewriteAllocStore(function, ss, &new_instructions, type_store, alloc);
                    instruction.deinit(alloc);
                },
                .subscript => |s| {
                    const src_type = type_store.get(s.src.type);
                    if (src_type != .array and src_type != .lds_ptr) {
                        try new_instructions.append(alloc, instruction.*);
                        continue;
                    }

                    // dst <- array[index]
                    const scaled: TypedOperand = .{
                        .operand = function.nextTemp(),
                        .type = try type_store.intern(.i64, alloc),
                    };
                    const offset: TypedOperand = .{
                        .operand = function.nextTemp(),
                        .type = try type_store.intern(.i64, alloc),
                    };
                    const elem_type = src_type.getElementType(type_store.*);
                    const elem_size = try elem_type.sizeOfType(type_store.*);
                    // scaled = index
                    if (elem_size == 1) {
                        try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                            .dst = scaled,
                            .src = .{ .top = try s.index.clone(alloc) },
                        } } });
                    }
                    // scaled = index * element_size
                    else {
                        const element_size: TypedOperand = .{
                            .operand = function.nextTemp(),
                            .type = try type_store.intern(.i64, alloc),
                        };
                        try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                            .dst = element_size,
                            .src = .{ .constant = .{ .i64 = @intCast(elem_size) } },
                        } } });
                        try new_instructions.append(alloc, .{ .lir = .{ .binop = .{
                            .dst = scaled,
                            .op = .{ .bop = .mul },
                            .lhs = try s.index.clone(alloc),
                            .rhs = element_size,
                        } } });
                    }
                    // `offset = scaled + 8` or 0 for shared memory
                    const header: TypedOperand = .{
                        .operand = function.nextTemp(),
                        .type = try type_store.intern(.i64, alloc),
                    };
                    try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                        .dst = header,
                        .src = .{ .constant = .{ .i64 = if (src_type == .array) 8 else 0 } },
                    } } });
                    try new_instructions.append(alloc, .{ .lir = .{ .binop = .{
                        .dst = offset,
                        .op = .{ .bop = .add },
                        .lhs = scaled,
                        .rhs = header,
                    } } });
                    try new_instructions.append(alloc, .{ .lir = .{
                        .load_offset = .{
                            .dst = try s.dst.clone(alloc),
                            .src = try s.src.clone(alloc),
                            .offset = .{ .top = try offset.clone(alloc) },
                        },
                    } });
                    instruction.deinit(alloc);
                },
                .len => |l| {
                    const src_type = type_store.get(l.src.type);
                    if (src_type != .array) {
                        try new_instructions.append(alloc, instruction.*);
                        continue;
                    }
                    try new_instructions.append(alloc, .{ .lir = .{ .load_offset = .{
                        .dst = try l.dst.clone(alloc),
                        .src = try l.src.clone(alloc),
                        .offset = .{ .constant = .{ .i64 = 0 } },
                    } } });
                    instruction.deinit(alloc);
                },
                else => try new_instructions.append(alloc, instruction.*),
            }
        }
        block.instructions.deinit(alloc);
        block.instructions = new_instructions;
    }
}

/// calls malloc and stores size at index 0
fn lowerArrayAlloc(
    function: *Function,
    dst: TypedOperand,
    byte_count: ValueRef,
    array_length: ValueRef,
    new_instructions: *std.ArrayList(Instruction),
    type_store: *TypeStore,
    alloc: std.mem.Allocator,
) !void {
    const size_temp = function.nextTemp();
    try new_instructions.append(alloc, .{ .lir = .{ .move = .{
        .dst = .{
            .operand = size_temp,
            .type = try type_store.intern(.i64, alloc),
        },
        .src = byte_count,
    } } });
    const args = try alloc.dupe(TypedOperand, &.{
        .{
            .operand = size_temp,
            .type = try type_store.intern(.i64, alloc),
        },
    });
    try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
        .dst = try dst.clone(alloc),
        .callee = .{
            .direct = try alloc.dupe(u8, "arena_malloc"),
        },
        .args = args,
    } } });
    // store array size
    {
        const src = function.nextTemp();
        try new_instructions.append(alloc, .{ .lir = .{ .move = .{
            .dst = .{
                .operand = src,
                .type = try type_store.intern(.i64, alloc),
            },
            .src = array_length,
        } } });
        try new_instructions.append(alloc, .{
            .lir = .{ .store_offset = .{
                .dst = try dst.clone(alloc),
                .offset = .{ .constant = .{ .i64 = 0 } },
                .src = .{
                    .operand = src,
                    .type = try type_store.intern(.i64, alloc),
                },
            } },
        });
    }
}

fn rewriteAllocStore(
    function: *Function,
    ss: SubscriptStore,
    new_instructions: *std.ArrayList(Instruction),
    type_store: *TypeStore,
    alloc: std.mem.Allocator,
) !void {
    const scaled: TypedOperand = .{
        .operand = function.nextTemp(),
        .type = try type_store.intern(.i64, alloc),
    };
    const offset: TypedOperand = .{
        .operand = function.nextTemp(),
        .type = try type_store.intern(.i64, alloc),
    };
    const target_type = type_store.get(ss.target.type);
    const elem_type = target_type.getElementType(type_store.*);
    const elem_size = try elem_type.sizeOfType(type_store.*);
    // scaled = index
    if (elem_size == 1) {
        try new_instructions.append(alloc, .{ .lir = .{ .move = .{
            .dst = scaled,
            .src = .{ .top = ss.index },
        } } });
    }
    // scaled = index * element_size
    else {
        const element_size: TypedOperand = .{
            .operand = function.nextTemp(),
            .type = try type_store.intern(.i64, alloc),
        };
        try new_instructions.append(alloc, .{ .lir = .{ .move = .{
            .dst = element_size,
            .src = .{ .constant = .{ .i64 = @intCast(elem_size) } },
        } } });
        try new_instructions.append(alloc, .{ .lir = .{ .binop = .{
            .dst = scaled,
            .op = .{ .bop = .mul },
            .lhs = ss.index,
            .rhs = element_size,
        } } });
    }
    // `offset = scaled + 8` or 0 for shared memory
    const header: TypedOperand = .{
        .operand = function.nextTemp(),
        .type = try type_store.intern(.i64, alloc),
    };
    try new_instructions.append(alloc, .{ .lir = .{ .move = .{
        .dst = header,
        .src = .{ .constant = .{
            .i64 = if (target_type == .array) 8 else 0,
        } },
    } } });
    try new_instructions.append(alloc, .{ .lir = .{ .binop = .{
        .dst = offset,
        .op = .{ .bop = .add },
        .lhs = scaled,
        .rhs = header,
    } } });

    const elem_id = try type_store.intern(elem_type, alloc);
    const src: TypedOperand = switch (ss.src) {
        .top => |top| .{
            .operand = top.operand,
            .type = elem_id,
        },
        .constant => |c| blk: {
            const tmp = function.nextTemp();
            try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                .dst = .{
                    .operand = tmp,
                    .type = try type_store.intern(c.toType(), alloc),
                },
                .src = .{ .constant = c },
            } } });
            break :blk .{
                .operand = tmp,
                .type = elem_id,
            };
        },
    };

    try new_instructions.append(alloc, .{ .lir = .{ .store_offset = .{
        .dst = try ss.target.clone(alloc),
        .offset = .{ .top = try offset.clone(alloc) },
        .src = src,
    } } });
}
