const std = @import("std");
const HashMap = std.AutoHashMap;
const Operand = @import("common").alloc.Operand;
const ValueRef = @import("common").ir.ValueRef;
const TypedOperand = @import("common").alloc.TypedOperand;
const TypeStore = @import("common").types.TypeStore;
const Function = @import("common").function.Function;
const Program = @import("common").program.Program;
const Instruction = @import("common").mir.Instruction;

/// handles buisness logic of storing [size] [elements...] when consumers just see elements
pub fn rewrite(program: *Program, alloc: std.mem.Allocator) !void {
    try rewriteFunction(&program.main, &program.type_store, alloc);
    for (program.functions.items) |*function| {
        try rewriteFunction(function, &program.type_store, alloc);
    }
}

fn rewriteFunction(function: *Function, type_store: *TypeStore, alloc: std.mem.Allocator) !void {
    for (function.blocks.items) |*block| {
        var new_instructions = std.ArrayList(Instruction).empty;
        try new_instructions.ensureTotalCapacity(alloc, block.instructions.items.len);
        errdefer new_instructions.deinit(alloc);

        for (block.instructions.items) |*instruction| {
            switch (instruction.*) {
                .len => |l| {
                    const src_type = type_store.get(l.src.type);
                    if (src_type == .tuple) {
                        const tuple = src_type.tuple;
                        try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                            .dst = l.dst,
                            .src = .{ .constant = .{ .i64 = @intCast(tuple.len) } },
                        } } });
                        instruction.deinit(alloc);
                    } else {
                        try new_instructions.append(alloc, instruction.*);
                    }
                },
                .subscript => |s| {
                    const src_type = type_store.get(s.src.type);
                    if (src_type != .tuple) {
                        try new_instructions.append(alloc, instruction.*);
                        continue;
                    }
                    const scaled: TypedOperand = .{
                        .operand = function.nextTemp(),
                        .type = try type_store.intern(.i64, alloc),
                    };
                    // scaled = index * 8
                    const eight: TypedOperand = .{
                        .operand = function.nextTemp(),
                        .type = try type_store.intern(.i64, alloc),
                    };
                    try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                        .dst = eight,
                        .src = .{ .constant = .{ .i64 = 8 } },
                    } } });
                    try new_instructions.append(alloc, .{ .lir = .{ .binop = .{
                        .dst = scaled,
                        .lhs = s.index,
                        .op = .{ .bop = .mul },
                        .rhs = eight,
                    } } });
                    try new_instructions.append(alloc, .{ .lir = .{
                        .load_offset = .{
                            .dst = try s.dst.clone(alloc),
                            .src = try s.src.clone(alloc),
                            .offset = .{ .top = scaled },
                        },
                    } });
                    instruction.deinit(alloc);
                },
                .tuple_literal => |tl| {
                    const bytes: TypedOperand = .{
                        .operand = function.nextTemp(),
                        .type = try type_store.intern(.i64, alloc),
                    };
                    try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                        .dst = bytes,
                        .src = .{ .constant = .{ .i64 = @intCast(tl.elements.len * 8) } },
                    } } });
                    const args = try alloc.alloc(TypedOperand, 1);
                    args[0] = bytes;
                    try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                        .dst = try tl.dst.clone(alloc),
                        .callee = .{ .direct = try alloc.dupe(u8, "arena_malloc") },
                        .args = args,
                    } } });

                    for (tl.elements, 0..) |element, i| {
                        const src = switch (element) {
                            .constant => |c| blk: {
                                const constant: TypedOperand = .{
                                    .operand = function.nextTemp(),
                                    .type = try type_store.intern(c.toType(), alloc),
                                };
                                try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                                    .dst = constant,
                                    .src = .{ .constant = c },
                                } } });
                                break :blk constant;
                            },
                            .top => |top| top,
                        };
                        try new_instructions.append(alloc, .{ .lir = .{ .store_offset = .{
                            .dst = try tl.dst.clone(alloc),
                            .offset = .{ .constant = .{ .i64 = @intCast(i * 8) } },
                            .src = try src.clone(alloc),
                        } } });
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
