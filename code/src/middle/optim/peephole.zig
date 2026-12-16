const std = @import("std");
const ArrayList = std.ArrayList;
const HashMap = std.AutoHashMap;

const Operand = @import("common").alloc.Operand;
const Function = @import("common").function.Function;
const ConstValue = @import("common").ir.ConstValue;
const Program = @import("common").program.Program;
const Instruction = @import("common").mir.Instruction;
const LirInstruction = @import("common").lir.Instruction;
const BinOpInstruction = @FieldType(LirInstruction, "binop");
const BinOp = @FieldType(BinOpInstruction, "op");

/// perform constant propogation
/// ex) temp_1 <- 4, use this instead of temp later
/// and also constant folding
/// ex) temp_2 <- 4 * 8 => temp_2 <- 32
pub fn run(program: *Program, alloc: std.mem.Allocator) !void {
    try runFunction(&program.main, alloc);
    for (program.functions.items) |*function| {
        try runFunction(function, alloc);
    }
}

pub fn runFunction(function: *Function, alloc: std.mem.Allocator) !void {
    for (function.blocks.items) |*block| {
        var new_instructions: ArrayList(Instruction) = .empty;
        try new_instructions.ensureTotalCapacity(alloc, block.instructions.items.len);
        errdefer new_instructions.deinit(alloc);

        var copy_map: HashMap(Operand, ConstValue) = .init(alloc);
        defer copy_map.deinit();

        for (block.instructions.items) |*instruction| {
            switch (instruction.*) {
                .lir => |lir| switch (lir) {
                    .move => |mov| {
                        switch (mov.src) {
                            .constant => |c| try copy_map.put(mov.dst.operand, c),
                            .top => {},
                        }
                        try new_instructions.append(alloc, instruction.*);
                    },
                    .binop => |bop| {
                        if (rewriteIntoMove(bop, &copy_map)) |simplification| {
                            switch (simplification) {
                                .lhs => {
                                    try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                                        .dst = bop.dst,
                                        .src = .{ .top = bop.lhs },
                                    } } });
                                },
                                .rhs => {
                                    try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                                        .dst = bop.dst,
                                        .src = .{ .top = bop.rhs },
                                    } } });
                                },
                                .constant => |value| {
                                    try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                                        .dst = bop.dst,
                                        .src = .{ .constant = value },
                                    } } });
                                    try copy_map.put(bop.dst.operand, value);
                                },
                            }
                        } else {
                            try new_instructions.append(alloc, instruction.*);
                        }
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

const SimplificationValue = union(enum) {
    lhs,
    rhs,
    constant: ConstValue,
};

/// return an Operand iff there is a valid rewrite
fn rewriteIntoMove(binop: BinOpInstruction, copy_map: *const HashMap(Operand, ConstValue)) ?SimplificationValue {
    const lhs = copy_map.get(binop.lhs.operand);
    const rhs = copy_map.get(binop.rhs.operand);
    if (lhs) |lhs_value| {
        if (rhs) |rhs_value| {
            if (foldConstants(binop.op, lhs_value, rhs_value)) |constant| {
                return .{ .constant = constant };
            }
        }
    }

    switch (binop.op) {
        .bop => |bop| switch (bop) {
            .add => {
                if (rhs) |value| {
                    if (value.isZero()) return .lhs;
                }
                if (lhs) |value| {
                    if (value.isZero()) return .rhs;
                }
            },
            .sub => {
                if (rhs) |value| {
                    if (value.isZero()) return .lhs;
                }
            },
            .mul => {
                if (rhs) |value| {
                    if (value.isZero()) return .{ .constant = value };
                    if (value.isOne()) return .lhs;
                }
                if (lhs) |value| {
                    if (value.isZero()) return .{ .constant = value };
                    if (value.isOne()) return .rhs;
                }
            },
            .div => {
                if (rhs) |value| {
                    if (value.isOne()) return .lhs;
                }
            },
            .lshift, .rshift => {
                if (rhs) |value| {
                    if (value.isZero()) return .lhs;
                }
            },
            else => return null,
        },
        else => return null,
    }
    return null;
}

fn foldConstants(op: BinOp, lhs: ConstValue, rhs: ConstValue) ?ConstValue {
    switch (lhs) {
        .i64 => |lhs_i| switch (rhs) {
            .i64 => |rhs_i| switch (op) {
                .bop => |bop| switch (bop) {
                    .add => return .{ .i64 = lhs_i + rhs_i },
                    .sub => return .{ .i64 = lhs_i - rhs_i },
                    .mul => return .{ .i64 = lhs_i * rhs_i },
                    .pow => return .{ .i64 = std.math.powi(i64, lhs_i, rhs_i) catch return null },
                    else => return null,
                },
                else => return null,
            },
            else => return null,
        },
        .i32 => |lhs_i| switch (rhs) {
            .i32 => |rhs_i| switch (op) {
                .bop => |bop| switch (bop) {
                    .add => return .{ .i64 = lhs_i + rhs_i },
                    .sub => return .{ .i64 = lhs_i - rhs_i },
                    .mul => return .{ .i64 = lhs_i * rhs_i },
                    .pow => return .{ .i64 = std.math.powi(i32, lhs_i, rhs_i) catch return null },
                    else => return null,
                },
                else => return null,
            },
            else => return null,
        },
        else => return null,
    }
}
