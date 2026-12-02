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
fn rewriteFunction(program: *const Program, function: *Function, alloc: std.mem.Allocator) !void {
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
                    args[0] = switch (p.src.type) {
                        // i32 and f32 require a cast to their 64 bit versions
                        .f32 => blk: {
                            const dst: TypedOperand = .{
                                .operand = function.nextTemp(),
                                .type = .f64,
                            };
                            try new_instructions.append(alloc, .{ .lir = .{ .cast = .{
                                .dst = .{
                                    .operand = dst.operand,
                                    .type = .f64,
                                },
                                .src = try p.src.clone(alloc),
                            } } });
                            break :blk try dst.clone(alloc);
                        },
                        .i32 => blk: {
                            const dst: TypedOperand = .{
                                .operand = function.nextTemp(),
                                .type = .i64,
                            };
                            try new_instructions.append(alloc, .{ .lir = .{ .cast = .{
                                .dst = .{
                                    .operand = dst.operand,
                                    .type = .i64,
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
                    switch (p.src.type) {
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
                            for (u.members) |member| {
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
                            if (l.element.* == .char) {
                                try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                                    .dst = null,
                                    .callee = .{ .direct = try alloc.dupe(u8, "_print__print_string") },
                                    .args = args,
                                } } });
                            } else if (l.element.* == .i64 or l.element.* == .i32) {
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
                        .f64, .f32 => {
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
