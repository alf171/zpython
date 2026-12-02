const std = @import("std");
const ArrayList = std.ArrayList;
const HashMap = std.AutoHashMap;

const common = @import("common");
const Operand = common.alloc.Operand;
const BlockId = common.ir.BlockId;
const Copy = common.mir.Copy;
const Function = common.function.Function;
const Instruction = common.mir.Instruction;
const Program = common.program.Program;

pub fn eliminatePhi(program: *Program, alloc: std.mem.Allocator) !void {
    try eliminatePhiInFunction(&program.main, alloc);
    for (program.functions.items) |*function| {
        try eliminatePhiInFunction(function, alloc);
    }
}

pub fn simplifyTrivial(program: *Program, alloc: std.mem.Allocator) !void {
    while (try skipPhi(&program.main, alloc)) {}
    for (program.functions.items) |*function| {
        while (try skipPhi(function, alloc)) {}
    }
}

/// a value wasnt used in block so phi isnt required
fn skipPhi(function: *Function, alloc: std.mem.Allocator) !bool {
    for (function.blocks.items) |*block| {
        for (block.instructions.items, 0..) |instruction, index| {
            switch (instruction) {
                .phi => |phi| {
                    const dst = phi.dst.operand;
                    std.debug.assert(phi.inputs.len == 2);
                    const a = phi.inputs[0].value.operand;
                    const b = phi.inputs[1].value.operand;
                    const replacement: Operand = blk: {
                        // p = phi(entry: x, backedge: p)
                        if (!a.equal(dst) and b.equal(dst)) break :blk a;
                        // p = phi(x, x)
                        if (a.equal(b) and !a.equal(dst)) break :blk a;
                        // p = phi(x, y)
                        continue;
                    };

                    for (function.blocks.items) |*use_block| {
                        for (use_block.instructions.items) |*use_instruction| {
                            var uses = try use_instruction.getUsePtrs(alloc);
                            defer uses.deinit(alloc);
                            for (uses.items) |use| {
                                switch (use) {
                                    .top => |top| {
                                        if (top.operand.equal(dst)) {
                                            top.operand = replacement;
                                        }
                                    },
                                    .local => {},
                                }
                            }
                        }
                    }
                    var removed = block.instructions.orderedRemove(index);
                    removed.deinit(alloc);
                    return true;
                },
                else => {},
            }
        }
    }
    return false;
}

fn eliminatePhiInFunction(function: *Function, alloc: std.mem.Allocator) !void {
    for (function.blocks.items) |block| {
        // critical edge splitting will prevent there from being many blocks feeding into a single one
        var copies_per_pred: HashMap(BlockId, ArrayList(Copy)) = .init(alloc);
        defer {
            var it = copies_per_pred.valueIterator();
            while (it.next()) |copies| {
                copies.deinit(alloc);
            }
            copies_per_pred.deinit();
        }
        for (block.instructions.items) |instruction| {
            switch (instruction) {
                .phi => |phi| {
                    for (phi.inputs) |input| {
                        if (phi.dst.operand.equal(input.value.operand)) continue;
                        const entry = try copies_per_pred.getOrPut(input.pred);

                        if (!entry.found_existing) {
                            entry.value_ptr.* = ArrayList(Copy).empty;
                        }
                        try entry.value_ptr.append(alloc, .{
                            .dst = try phi.dst.clone(alloc),
                            .src = input.value.operand,
                        });
                    }
                },
                else => {},
            }
        }

        var it = copies_per_pred.iterator();
        while (it.next()) |key| {
            const copies = try key.value_ptr.toOwnedSlice(alloc);
            const instruction: Instruction = .{ .parallel_copy = .{
                .copies = copies,
            } };
            try insertParallelCopyBeforeTerminator(function, key.key_ptr.*, instruction, alloc);
        }
    }
    for (function.blocks.items) |*block| {
        try removePhisFromBlock(block, alloc);
    }
}

fn insertParallelCopyBeforeTerminator(function: *Function, pred: BlockId, instruction: Instruction, alloc: std.mem.Allocator) !void {
    var instructions = &function.blocks.items[pred].instructions;
    const len = instructions.items.len;

    if (len > 0) {
        switch (instructions.items[len - 1]) {
            .lir => |l| {
                switch (l) {
                    .jump, .branch => {
                        try instructions.insert(alloc, len - 1, instruction);
                        return;
                    },
                    else => {},
                }
            },
            else => {},
        }
    }
    try instructions.append(alloc, instruction);
}

fn removePhisFromBlock(block: *common.ir.BasicBlock, alloc: std.mem.Allocator) !void {
    var new_instructions = ArrayList(Instruction).empty;
    try new_instructions.ensureTotalCapacity(alloc, block.instructions.items.len);
    errdefer new_instructions.deinit(alloc);
    for (block.instructions.items) |*instruction| {
        switch (instruction.*) {
            .phi => {
                instruction.deinit(alloc);
            },
            else => |ins| try new_instructions.append(alloc, ins),
        }
    }

    block.instructions.deinit(alloc);
    block.instructions = new_instructions;
}

test "lower" {
    try std.testing.expectEqual(true, true);
}
