const std = @import("std");
const ArrayList = std.ArrayList;
const HashMap = std.AutoHashMap;
const StaticBitSet = std.bit_set.ArrayBitSet(usize, 256);
const Instruction = @import("common").mir.Instruction;
const Program = @import("common").program.Program;
const Function = @import("common").function.Function;
const Operand = @import("common").alloc.Operand;
const RegisterType = @import("common").register.RegisterType;
const TypeStore = @import("common").types.TypeStore;

// https://llvm.org/docs/doxygen/SIInsertWaitcnts_8cpp_source.html
// insert global waits
pub fn run(program: *Program, alloc: std.mem.Allocator) !void {
    for (program.functions.items) |*function| {
        try runFunction(function, program.type_store, alloc);
    }
}

fn runFunction(function: *Function, type_store: TypeStore, alloc: std.mem.Allocator) !void {
    if (function.kind != .gpu_kernel) return;
    var pending_vgprs: StaticBitSet = .initEmpty();
    var pending_sgprs: StaticBitSet = .initEmpty();
    var pending_lds_vgprs: StaticBitSet = .initEmpty();
    // defer pending.deinit();
    for (function.blocks.items) |*block| {
        var new_instructions: ArrayList(Instruction) = .empty;
        try new_instructions.ensureTotalCapacity(alloc, block.instructions.items.len);
        errdefer new_instructions.deinit(alloc);
        for (block.instructions.items) |*instruction| {
            // emit vmcnt(0) if needed
            // case 1: jump or branch needs a clear
            if (instruction.* == .lir and (instruction.lir == .jump or instruction.lir == .branch) and pending_vgprs.count() != 0) {
                // emit vector wait
                try new_instructions.append(alloc, .{ .lir = .{ .waitcnt = .{
                    .vmcnt = 0,
                } } });
                pending_vgprs = .initEmpty();
            }
            if (instruction.* == .lir and (instruction.lir == .jump or instruction.lir == .branch) and (pending_sgprs.count() != 0 or pending_lds_vgprs.count() != 0)) {
                // emit vector wait
                try new_instructions.append(alloc, .{ .lir = .{ .waitcnt = .{
                    .lgkmcnt = 0,
                } } });
                pending_sgprs = .initEmpty();
                pending_lds_vgprs = .initEmpty();
            }
            // case 2: a use of something pending
            var uses = try instruction.getUses(alloc);
            defer uses.deinit(alloc);
            var needs_vgpr_wait = if (instruction.getDefines()) |def|
                def == .top and overlaps(&pending_vgprs, def.top.operand, .vgpr)
            else
                false;
            var needs_sgpr_wait = if (instruction.getDefines()) |def|
                def == .top and overlaps(&pending_sgprs, def.top.operand, .sgpr)
            else
                false;
            var needs_lds_wait = if (instruction.getDefines()) |def|
                def == .top and overlaps(&pending_lds_vgprs, def.top.operand, .vgpr)
            else
                false;
            for (uses.items) |use| {
                if (use != .top) continue;
                needs_vgpr_wait = needs_vgpr_wait or overlaps(&pending_vgprs, use.top.operand, .vgpr);
                needs_sgpr_wait = needs_sgpr_wait or overlaps(&pending_sgprs, use.top.operand, .sgpr);
                needs_lds_wait = needs_lds_wait or overlaps(&pending_lds_vgprs, use.top.operand, .vgpr);
            }
            // emit vector wait
            if (needs_vgpr_wait) {
                try new_instructions.append(alloc, .{ .lir = .{ .waitcnt = .{
                    .vmcnt = 0,
                } } });
                pending_vgprs = .initEmpty();
            }
            if (needs_sgpr_wait or needs_lds_wait) {
                try new_instructions.append(alloc, .{ .lir = .{ .waitcnt = .{
                    .lgkmcnt = 0,
                } } });
                pending_sgprs = .initEmpty();
                pending_lds_vgprs = .initEmpty();
            }
            // emit instruction
            try new_instructions.append(alloc, instruction.*);
            // keep pending up to date
            switch (instruction.*) {
                .lir => |lir| {
                    switch (lir) {
                        .load_offset => |lo| {
                            const reg = lo.dst.operand.reg;
                            const start: usize = reg.id;
                            const src_type = type_store.get(lo.src.type);
                            const pending = if (src_type != .lds_ptr) &pending_vgprs else &pending_lds_vgprs;
                            pending.setRangeValue(.{ .start = start, .end = start + reg.count() }, true);
                        },
                        .waitcnt => |w| {
                            if (w == .lgkmcnt and w.lgkmcnt == 0) {
                                pending_sgprs = .initEmpty();
                                pending_lds_vgprs = .initEmpty();
                            }
                        },
                        else => {},
                    }
                },
                .function_param => |fp| {
                    const reg = fp.dst.operand.reg;
                    const start: usize = reg.id;
                    pending_sgprs.setRangeValue(.{ .start = start, .end = start + reg.count() }, true);
                },
                .global_idx => {
                    pending_sgprs = .initEmpty();
                    pending_lds_vgprs = .initEmpty();
                },
                else => {},
            }
        }
        block.instructions.deinit(alloc);
        block.instructions = new_instructions;
    }
}

fn overlaps(pending: *const StaticBitSet, operand: Operand, register_type: RegisterType) bool {
    if (operand != .reg or operand.reg.type != register_type) return false;
    const start: usize = operand.reg.id;
    for (start..start + operand.reg.count()) |id| {
        if (pending.isSet(id)) return true;
    }
    return false;
}
