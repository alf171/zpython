const std = @import("std");
const ArrayList = std.ArrayList;
const HashMap = std.HashMap;
const Operand = @import("common").alloc.Operand;
const TypedOperand = @import("common").alloc.TypedOperand;
const TypeInfo = @import("common").types.TypeInfo;
const ValueRef = @import("common").ir.ValueRef;
const Function = @import("common").function.Function;
const Program = @import("common").program.Program;
const Instruction = @import("common").mir.Instruction;

pub fn rewrite(program: *Program, alloc: std.mem.Allocator) !void {
    try rewriteFunction(program, &program.main, alloc);
    for (program.functions.items) |*function| {
        try rewriteFunction(program, function, alloc);
    }
}

/// rewrite function distructively
fn rewriteFunction(program: *Program, function: *Function, alloc: std.mem.Allocator) !void {
    for (function.blocks.items) |*block| {
        var new_instructions: ArrayList(Instruction) = .empty;
        try new_instructions.ensureTotalCapacity(alloc, block.instructions.items.len);
        errdefer new_instructions.deinit(alloc);
        for (block.instructions.items) |*instruction| {
            switch (instruction.*) {
                .print => |p| {
                    const args = if (p.end != null)
                        try alloc.alloc(TypedOperand, 2)
                    else
                        try alloc.alloc(TypedOperand, 1);

                    errdefer {
                        for (args) |arg| arg.deinit(alloc);
                        alloc.free(args);
                    }
                    const src_type = program.type_store.get(p.src.type);
                    args[0] = switch (src_type) {
                        // i32 and f32 require a cast to their 64 bit versions
                        .f32, .bf16 => blk: {
                            const dst: TypedOperand = .{
                                .operand = function.nextTemp(),
                                .type = try program.type_store.intern(.f64, alloc),
                            };
                            try new_instructions.append(alloc, .{ .lir = .{ .cast = .{
                                .dst = .{
                                    .operand = dst.operand,
                                    .type = try program.type_store.intern(.f64, alloc),
                                },
                                .src = try p.src.clone(alloc),
                            } } });
                            break :blk try dst.clone(alloc);
                        },
                        .i32 => blk: {
                            const dst: TypedOperand = .{
                                .operand = function.nextTemp(),
                                .type = try program.type_store.intern(.i64, alloc),
                            };
                            try new_instructions.append(alloc, .{ .lir = .{ .cast = .{
                                .dst = .{
                                    .operand = dst.operand,
                                    .type = try program.type_store.intern(.i64, alloc),
                                },
                                .src = try p.src.clone(alloc),
                            } } });
                            break :blk try dst.clone(alloc);
                        },
                        else => try p.src.clone(alloc),
                    };
                    if (p.end) |end| {
                        args[1] = try end.clone(alloc);
                    }
                    switch (src_type) {
                        .instance => |i| {
                            const class = &program.classes.items[i.class_id].kind.record;
                            const method = class.findMethod("__print__") orelse {
                                return error.CantPrintWithoutStr;
                            };
                            try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                                .dst = null,
                                .callee = .{ .direct = try alloc.dupe(u8, method.function_label) },
                                .args = args,
                            } } });
                        },
                        // HACK: union will just run the instance's print
                        // FIXME: ADD A TYPE PASS TO REMOVE UNIONs
                        .@"union" => |u| {
                            var instance: ?TypeInfo = null;
                            for (u.members) |member_id| {
                                const member = program.type_store.get(member_id);
                                if (member == .instance) {
                                    instance = member;
                                }
                            }
                            if (instance == null) {
                                return error.UnsupportUnionPrint;
                            }
                            // repeat code
                            const class = &program.classes.items[instance.?.instance.class_id].kind.record;
                            const method = class.findMethod("__print__") orelse {
                                return error.CantPrintWithoutStr;
                            };
                            try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                                .dst = null,
                                .callee = .{ .direct = try alloc.dupe(u8, method.function_label) },
                                .args = args,
                            } } });
                        },
                        .array => |l| {
                            const element = program.type_store.get(l);
                            if (element == .char) {
                                try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                                    .dst = null,
                                    .callee = .{ .direct = try alloc.dupe(u8, "_print__print_string") },
                                    .args = args,
                                } } });
                            } else if (element == .i64 or element == .i32) {
                                try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                                    .dst = null,
                                    .callee = .{ .direct = try alloc.dupe(u8, "_print__print_int_array") },
                                    .args = args,
                                } } });
                            }
                        },
                        .bool => {
                            try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                                .dst = null,
                                .callee = .{ .direct = try alloc.dupe(u8, "_print__print_bool") },
                                .args = args,
                            } } });
                        },
                        .i64, .i32, .@"enum" => {
                            try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                                .dst = null,
                                .callee = .{ .direct = try alloc.dupe(u8, "_print__print_int") },
                                .args = args,
                            } } });
                        },
                        .f64, .f32, .bf16 => {
                            try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                                .dst = null,
                                .callee = .{ .direct = try alloc.dupe(u8, "_print__print_float") },
                                .args = args,
                            } } });
                        },
                        .none => {
                            try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                                .dst = null,
                                .callee = .{ .direct = try alloc.dupe(u8, "_print__print_none") },
                                .args = args,
                            } } });
                        },
                        else => |e| {
                            std.debug.print("dont support print of type {s}\n", .{@tagName(e)});
                            return error.UnsupportedPrint;
                        },
                    }
                    instruction.deinit(alloc);
                },
                else => try new_instructions.append(alloc, instruction.*),
            }
        }
        block.instructions.deinit(alloc);
        block.instructions = new_instructions;
    }
}
