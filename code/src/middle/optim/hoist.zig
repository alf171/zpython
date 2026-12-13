const std = @import("std");
const ArrayList = std.ArrayList;
const HashMap = std.AutoHashMap;

const Block = @import("common").ir.BasicBlock;
const Function = @import("common").function.Function;
const Program = @import("common").program.Program;
const AllocProgram = @import("common").alloc.AllocProgram;
const Operand = @import("common").alloc.Operand;
const RegisterOperands = @import("common").alloc.RegisterOperands;
const LocalId = @import("common").ir.LocalId;
const Instruction = @import("common").mir.Instruction;
const SeenValue = @import("common").ir.SeenValue;
const TypeId = @import("common").types.TypeId;
const TypeInfo = @import("common").types.TypeInfo;
const TypeStore = @import("common").types.TypeStore;

const LoopWrites = struct {
    global: bool = false,
    lds: bool = false,

    pub fn mayAlias(self: @This(), t: TypeId, type_store: TypeStore) bool {
        return switch (type_store.get(t)) {
            .instance, .array => self.global,
            .lds_ptr => self.lds,
            else => true,
        };
    }
};

fn loopWriteEffects(header: *const Block, body: *const Block, type_store: TypeStore) LoopWrites {
    var writes: LoopWrites = .{};
    for ([_]*const Block{ header, body }) |block| {
        for (block.instructions.items) |instruction| {
            switch (instruction) {
                .phi => {},
                .lir => |lir| switch (lir) {
                    .store_offset => |store| {
                        const dst_type = type_store.get(store.dst.type);
                        switch (dst_type) {
                            .instance, .array => writes.global = true,
                            .lds_ptr => writes.lds = true,
                            else => return .{ .global = true, .lds = true },
                        }
                    },
                    .load_offset, .load_local, .store_local, .binop, .unaryop, .move, .cast, .select, .jump, .branch, .waitcnt, .s_barrier => {},
                    else => return .{ .global = true, .lds = true },
                },
                else => return .{ .global = true, .lds = true },
            }
        }
    }
    return writes;
}

/// run loop invariant code motion
pub fn run(program: *Program, alloc: std.mem.Allocator) !void {
    try runFunction(&program.main, program.type_store, alloc);
    for (program.functions.items) |*function| {
        try runFunction(function, program.type_store, alloc);
    }
}

// compute dominators?
fn runFunction(function: *Function, type_store: TypeStore, alloc: std.mem.Allocator) !void {
    var defined_in_loop: HashMap(Operand, void) = .init(alloc);
    defer defined_in_loop.deinit();
    for (function.blocks.items) |*block| {
        // header -> block1 -> (block2/block3) -/-> block1
        if (block.successors.items.len != 1) {
            continue;
        }
        const block1 = &function.blocks.items[block.successors.items[0]];
        if (block1.successors.items.len != 2) {
            continue;
        }
        const block2 = &function.blocks.items[block1.successors.items[0]];
        const block3 = &function.blocks.items[block1.successors.items[1]];
        // keep track of back_block, body_block
        const block2_back = block2.successors.items.len == 1 and block2.successors.items[0] == block1.id;
        const block3_back = block3.successors.items.len == 1 and block3.successors.items[0] == block1.id;
        // need to alternate
        if (block2_back == block3_back) continue;
        const body_block = if (block2_back) block2 else block3;
        if (body_block.id == block.id) continue;

        // defined_in_loop = def(header) \union def(body)
        for (block1.instructions.items) |instruction| {
            if (instruction.getDefines()) |def| {
                switch (def) {
                    .top => |top| try defined_in_loop.put(top.operand, {}),
                    .local => {},
                }
            }
        }
        for (body_block.instructions.items) |instruction| {
            if (instruction.getDefines()) |def| {
                switch (def) {
                    .top => |top| try defined_in_loop.put(top.operand, {}),
                    .local => {},
                }
            }
        }

        // fold load_offset
        var i: usize = 0;
        const writes = loopWriteEffects(block1, body_block, type_store);
        while (i < body_block.instructions.items.len) {
            const instruction = body_block.instructions.items[i];
            const dst: ?Operand = switch (instruction) {
                .lir => |lir| switch (lir) {
                    .load_offset => |lo| if (lo.offset == .constant and !defined_in_loop.contains(lo.src.operand) and !writes.mayAlias(lo.src.type, type_store))
                        lo.dst.operand
                    else
                        null,
                    .binop => |bop| blk: {
                        if (bop.op == .bop and (bop.op.bop == .add or bop.op.bop == .mul) and !defined_in_loop.contains(bop.lhs.operand) and !defined_in_loop.contains(bop.rhs.operand)) {
                            break :blk bop.dst.operand;
                        }
                        break :blk null;
                    },
                    else => null,
                },
                else => null,
            };
            if (dst) |operand| {
                // std.debug.print("HOIST CHANCE IN {s}\n", .{function.name});
                const jump_index = block.instructions.items.len - 1;
                try block.instructions.ensureUnusedCapacity(alloc, 1);
                const moved = body_block.instructions.orderedRemove(i);
                block.instructions.insertAssumeCapacity(jump_index, moved);
                _ = defined_in_loop.remove(operand);
                continue;
            }
            i += 1;
        }
        defined_in_loop.clearRetainingCapacity();
    }
}
