const std = @import("std");
const ArrayList = std.ArrayList;

const common = @import("common");
const Operand = common.alloc.Operand;
const Program = common.program.Program;
const TypeInfo = common.types.TypeInfo;
const TypeStore = common.types.TypeStore;
const Block = common.ir.BasicBlock;
const ConstValue = common.ir.ConstValue;
const BasicBlock = common.ir.BasicBlock;
const Function = common.function.Function;
const ValueRef = common.ir.ValueRef;
const ColoredGraph = @import("middle").color.ColoredGraph;
const Abi = @import("../gpu_abi.zig").GpuAbi;
const RegisterUsage = @import("../gpu_abi.zig").RegisterUsage;

pub fn emit(
    program: *const Program,
    abi: Abi,
    alloc: std.mem.Allocator,
) ![]u8 {
    var out: ArrayList(u8) = .empty;
    errdefer out.deinit(alloc);

    try emitHeader(&out, alloc);
    for (program.functions.items) |function| {
        if (function.kind != .gpu_kernel) {
            continue;
        }
        try emitKernel(&out, &function, abi, program.type_store, alloc);
    }

    return out.toOwnedSlice(alloc);
}

pub fn emitKernel(
    out: *ArrayList(u8),
    function: *const Function,
    abi: Abi,
    type_store: TypeStore,
    alloc: std.mem.Allocator,
) !void {
    var lds_bytes: usize = 0;
    try emitKernelHeader(out, function.label, alloc);
    for (function.blocks.items) |block| {
        try out.print(alloc, "{s}_L{d}:\n", .{ function.label, block.id });
        for (block.instructions.items) |instruction| {
            switch (instruction) {
                .function_param => |fp| {
                    const dst = try abi.regFor(fp.dst.operand);
                    if (dst.reg_type != .sgpr) return error.InvalidGpuRegisterClass;

                    const kernel_offset = fp.index * 8;
                    switch (dst.count) {
                        1 => {
                            try out.print(alloc, "\ts_load_b32 s{d}, s[2:3], {d}\n", .{ dst.base, kernel_offset });
                        },
                        2 => {
                            try out.print(alloc, "\ts_load_b64 s[{d}:{d}], s[2:3], {d}\n", .{ dst.base, dst.base + 1, kernel_offset });
                        },
                        else => return error.NotImpl,
                    }
                },
                .global_idx => |gi| {
                    const dst = try abi.regFor(gi.dst.operand);
                    if (dst.reg_type != .vgpr) return error.InvalidGpuRegisterClass;
                    switch (gi.axis) {
                        .constant => |c| {
                            const scratch = try abi.scratchReg(0, 1, .sgpr);
                            const axis = try c.valueAsIntImm();
                            const offset: u16 = if (axis == 2) 8 else 4;
                            const field = (16 << 16) | @as(u32, if (axis == 1) 16 else 0);
                            // if (dst.count == 2)
                            //     try out.print(alloc, "\tv_mov_b32_e32 v{d}, 0\n", .{dst.base + 1});
                            try out.print(alloc, "\ts_load_b32 s{d}, s[0:1], {d}\n", .{ scratch.base, offset });
                            // TODO: lower the dispatch load before hand to remove the wait
                            try out.appendSlice(alloc, "\ts_waitcnt lgkmcnt(0)\n");
                            // scratch = workgroup_size[axis]
                            try out.print(alloc, "\ts_bfe_u32 s{d}, s{d}, {d}\n", .{ scratch.base, scratch.base, field });
                            // extract the local id
                            try out.print(alloc, "\tv_bfe_u32 v{d}, v0, {d}, 10\n", .{ dst.base, axis * 10 });
                            // axis starts at reg s5
                            // scratch = group_id[axis] * workgroup_size[axis]
                            try out.print(alloc, "\ts_mul_i32 s{d}, s{d}, s{d}\n", .{ scratch.base, 4 + axis, scratch.base });
                            // dst = group_offset + local id
                            try out.print(alloc, "\tv_add_u32 v{d}, s{d}, v{d}\n", .{ dst.base, scratch.base, dst.base });

                            if (dst.count == 2) {
                                try out.print(alloc, "\tv_mov_b32_e32 v{d}, 0\n", .{dst.base + 1});
                            }
                        },
                        else => |e| {
                            std.debug.print("cant handle {s}\n", .{@tagName(e)});
                            return error.NotImpl;
                        },
                    }
                },
                .local_idx => |li| {
                    const dst = try abi.regFor(li.dst.operand);
                    const axis = try li.axis.constant.valueAsIntImm();
                    try out.print(alloc, "\tv_bfe_u32 v{d}, v0, {d}, 10\n", .{ dst.base, axis * 10 });
                    std.debug.assert(dst.count == 1);
                },
                .workgroup_alloc => |wa| {
                    const dst = try abi.regFor(wa.dst.operand);
                    try out.print(alloc, "\tv_mov_b32_e32 v{d}, {d}\n", .{ dst.base, lds_bytes });
                    if (dst.count == 2) {
                        try out.print(alloc, "\tv_mov_b32_e32 v{d}, 0\n", .{dst.base + 1});
                    }
                    const bytes = switch (wa.byte_count) {
                        .constant => |c| try c.valueAsIntImm(),
                        .top => return error.InvalidLdsSize,
                    };
                    lds_bytes += @intCast(bytes);
                },
                .lir => |lir| switch (lir) {
                    .function_return => |fr| {
                        if (fr.value != null) return error.UnsupportedGpu;
                        try out.appendSlice(alloc, "\ts_endpgm\n");
                    },
                    .move => |m| {
                        const dst = try abi.regFor(m.dst.operand);
                        if (dst.reg_type != .vgpr) return error.InvalidGpuRegisterClass;
                        switch (m.src) {
                            .constant => |c| switch (c) {
                                .i32, .i64, .f64, .f32, .bf16, .bool => {
                                    const bits: u64 = switch (c) {
                                        // FIXME: fix for compiler bug
                                        .i32 => @bitCast(try c.valueAsIntImm()),
                                        else => c.toBits(),
                                    };
                                    const low: u32 = @truncate(bits);
                                    if (dst.count == 1) {
                                        try out.print(alloc, "\tv_mov_b32_e32 v{d}, {d}\n", .{ dst.base, low });
                                    } else {
                                        std.debug.assert(dst.count == 2);
                                        const high: u32 = @truncate(bits >> 32);

                                        try out.print(alloc, "\tv_mov_b32_e32 v{d}, {d}\n", .{ dst.base, low });
                                        try out.print(alloc, "\tv_mov_b32_e32 v{d}, {d}\n", .{ dst.base + 1, high });
                                    }
                                },
                                else => |e| {
                                    std.debug.print("cant handle {s}\n", .{@tagName(e)});
                                    return error.NotImpl;
                                },
                            },
                            .top => |top| switch (type_store.get(top.type)) {
                                .array, .ptr, .i64, .f64, .instance => {
                                    const src = try abi.regFor(top.operand);
                                    std.debug.assert(dst.reg_type == .vgpr);
                                    std.debug.assert(dst.count == 2);
                                    std.debug.assert(src.count == 2);
                                    const src_reg_lo = try src.toString(alloc);
                                    defer alloc.free(src_reg_lo);
                                    const src_reg_hi = try src.toStringAt(1, alloc);
                                    defer alloc.free(src_reg_hi);
                                    try out.print(alloc, "\tv_mov_b32_e32 v{d}, {s}\n", .{ dst.base, src_reg_lo });
                                    try out.print(alloc, "\tv_mov_b32_e32 v{d}, {s}\n", .{ dst.base + 1, src_reg_hi });
                                },
                                .i32, .f32, .bool => {
                                    std.debug.assert(dst.reg_type == .vgpr);
                                    const src = try abi.regFor(top.operand);
                                    const src_reg = try src.toString(alloc);
                                    defer alloc.free(src_reg);
                                    std.debug.assert(dst.count == 1);
                                    std.debug.assert(src.count == 1);
                                    try out.print(alloc, "\tv_mov_b32_e32 v{d}, {s}\n", .{ dst.base, src_reg });
                                },
                                else => |e| {
                                    std.debug.print("cant handle {s}\n", .{@tagName(e)});
                                    return error.NotImpl;
                                },
                            },
                        }
                    },
                    .binop => |binop| {
                        const dst = try abi.regFor(binop.dst.operand);
                        const dst_type = type_store.get(binop.dst.type);
                        std.debug.assert(dst.reg_type == .vgpr);
                        const lhs = try abi.regFor(binop.lhs.operand);
                        const rhs = try abi.regFor(binop.rhs.operand);
                        switch (binop.op) {
                            .cmp => |cmp| {
                                std.debug.assert(dst.reg_type == .vgpr);
                                std.debug.assert(lhs.reg_type == .vgpr);
                                std.debug.assert(rhs.reg_type == .vgpr);
                                std.debug.assert(lhs.count == 1);
                                std.debug.assert(rhs.count == 1);
                                const lhs_type = type_store.get(binop.lhs.type);
                                const t = switch (lhs_type) {
                                    .bool => "u32",
                                    .i32 => "i32",
                                    .f32 => "f32",
                                    else => |e| {
                                        std.debug.print("cant handle {s}\n", .{@tagName(e)});
                                        return error.NotImpl;
                                    },
                                };
                                // NOTE: rhs can technically be vector or scalar!
                                try out.print(alloc, "\tv_cmp_{s}_{s} vcc_lo, v{d}, v{d}\n", .{ condForCmp(cmp, lhs_type), t, lhs.base, rhs.base });
                                try out.print(alloc, "\tv_cndmask_b32 v{d}, 0, 1, vcc_lo\n", .{dst.base});
                            },
                            .bop => |bop| blk: {
                                var src0 = lhs;
                                var src1 = rhs;
                                if (bop.isCommutative() and src0.reg_type == .vgpr and src1.reg_type == .sgpr) {
                                    std.mem.swap(@TypeOf(src0), &src0, &src1);
                                }
                                if (dst.reg_type != .vgpr or src1.reg_type != .vgpr) {
                                    return error.InvalidGpuVop2Operand;
                                }
                                const dst_reg = try dst.toString(alloc);
                                defer alloc.free(dst_reg);
                                const src0_reg = try src0.toString(alloc);
                                defer alloc.free(src0_reg);
                                const src1_reg = try src1.toString(alloc);
                                defer alloc.free(src1_reg);
                                break :blk switch (bop) {
                                    .add => {
                                        switch (dst_type) {
                                            .f32 => try out.print(alloc, "\tv_add_f32 {s}, {s}, {s}\n", .{ dst_reg, src0_reg, src1_reg }),
                                            else => try out.print(alloc, "\tv_add_u32 {s}, {s}, {s}\n", .{ dst_reg, src0_reg, src1_reg }),
                                        }
                                        if (dst.count == 2)
                                            try out.print(alloc, "\tv_mov_b32_e32 v{d}, 0\n", .{dst.base + 1});
                                    },
                                    .mul => {
                                        switch (dst_type) {
                                            .f32 => {
                                                try out.print(alloc, "\tv_mul_f32 {s}, {s}, {s}\n", .{ dst_reg, src0_reg, src1_reg });
                                            },
                                            else => {
                                                try out.print(alloc, "\tv_mul_lo_u32 {s}, {s}, {s}\n", .{ dst_reg, src0_reg, src1_reg });
                                            },
                                        }
                                        // 0 out bits [32..64]
                                        if (dst.count == 2)
                                            try out.print(alloc, "\tv_mov_b32_e32 v{d}, 0\n", .{dst.base + 1});
                                    },
                                    .sub => {
                                        // sub is not communitiive
                                        std.debug.assert(src1.reg_type == .vgpr);
                                        switch (dst_type) {
                                            .f32 => try out.print(alloc, "\tv_sub_f32 {s}, {s}, {s}\n", .{ dst_reg, src0_reg, src1_reg }),
                                            else => try out.print(alloc, "\tv_sub_u32 {s}, {s}, {s}\n", .{ dst_reg, src0_reg, src1_reg }),
                                        }
                                    },
                                    .div => {
                                        // div is not communitiive
                                        std.debug.assert(src1.reg_type == .vgpr);
                                        switch (dst_type) {
                                            .f32 => {
                                                const reciprocal = try abi.scratchReg(0, 1, .vgpr);
                                                const reciprocal_reg = try reciprocal.toString(alloc);
                                                defer alloc.free(reciprocal_reg);
                                                // x/y => x * 1/y
                                                try out.print(alloc, "\tv_rcp_f32 {s}, {s}\n", .{ reciprocal_reg, src1_reg });
                                                try out.print(alloc, "\tv_mul_f32 {s}, {s}, {s}\n", .{ dst_reg, src0_reg, reciprocal_reg });
                                            },
                                            // TODO: impl
                                            .i32, .bool => {
                                                std.debug.print("swallowing exception from exp(bool, i32)\n", .{});
                                            },
                                            else => |e| {
                                                std.debug.print("cant handle {s}\n", .{@tagName(e)});
                                                return error.NotImpl;
                                            },
                                        }
                                    },
                                    else => |e| {
                                        std.debug.print("cant handle {s}\n", .{@tagName(e)});
                                        return error.NotImpl;
                                    },
                                };
                            },
                        }
                    },
                    .address_offset => |ao| {
                        const dst = try abi.regFor(ao.dst.operand);
                        const src = try abi.regFor(ao.src.operand);
                        std.debug.assert(dst.reg_type == .vgpr and dst.count == 2);
                        std.debug.assert(src.count == 2);
                        const prefix = if (src.reg_type == .sgpr) "s" else "v";
                        switch (ao.offset) {
                            .constant => |c| {
                                const bits: u64 = @bitCast(try c.valueAsIntImm());
                                const low: u32 = @truncate(bits);
                                const high: u32 = @truncate(bits >> 32);
                                try out.print(alloc, "\tv_add_co_u32 v{d}, vcc_lo, {s}{d}, {d}\n", .{ dst.base, prefix, src.base, low });
                                try out.print(alloc, "\tv_add_co_ci_u32 v{d}, vcc_lo, {s}{d}, {d}, vcc_lo\n", .{ dst.base + 1, prefix, src.base + 1, high });
                            },
                            .top => return error.NotImpl,
                        }
                    },
                    .store_offset => |so| {
                        const base = try abi.regFor(so.dst.operand);
                        const offset = switch (so.offset) {
                            .constant => return error.NotImpl,
                            .top => |top| try abi.regFor(top.operand),
                        };
                        const src = try abi.regFor(so.src.operand);
                        const dst_type = type_store.get(so.dst.type);
                        const src_type = type_store.get(so.src.type);
                        // emit ds_* variant
                        if (dst_type == .lds_ptr) {
                            // addr = base + offset
                            const addr = try abi.scratchReg(0, 1, .vgpr);
                            try out.print(alloc, "\tv_add_u32 v{d}, v{d}, v{d}\n", .{ addr.base, base.base, offset.base });
                            switch (src_type) {
                                .i64, .f64 => try out.print(alloc, "\tds_store_b64 v{d}, v[{d}:{d}]\n", .{ addr.base, src.base, src.base + 1 }),
                                .i32, .f32 => try out.print(alloc, "\tds_store_b32 v{d}, v{d}\n", .{ addr.base, src.base }),
                                .f16, .bf16 => try out.print(alloc, "\tds_store_b16 v{d}, v{d}\n", .{ addr.base, src.base }),
                                else => unreachable,
                            }
                            continue;
                        }

                        switch (base.reg_type) {
                            .sgpr => {
                                // *(base + offset) = src
                                switch (src_type) {
                                    .i64, .array => {
                                        try out.print(alloc, "\tglobal_store_b64 v{d}, v[{d}:{d}], s[{d}:{d}]\n", .{
                                            offset.base,
                                            src.base,
                                            src.base + 1,
                                            base.base,
                                            base.base + 1,
                                        });
                                    },
                                    .i32, .f32 => {
                                        try out.print(alloc, "\tglobal_store_b32 v{d}, v{d}, s[{d}:{d}]\n", .{
                                            offset.base,
                                            src.base,
                                            base.base,
                                            base.base + 1,
                                        });
                                    },
                                    .f16, .bf16 => {
                                        try out.print(alloc, "\tglobal_store_b16 v{d}, v{d}, s[{d}:{d}]\n", .{
                                            offset.base,
                                            src.base,
                                            base.base,
                                            base.base + 1,
                                        });
                                    },
                                    .bool => {
                                        try out.print(alloc, "\tglobal_store_b8 v{d}, v{d}, s[{d}:{d}]\n", .{
                                            offset.base,
                                            src.base,
                                            base.base,
                                            base.base + 1,
                                        });
                                    },
                                    else => |e| {
                                        std.debug.print("cant handle {s}\n", .{@tagName(e)});
                                        return error.NotImpl;
                                    },
                                }
                            },
                            .vgpr => {
                                std.debug.assert(base.count == 2);
                                std.debug.assert(offset.count == 2);
                                // *(base + offset) = src
                                // address = base + offset
                                const address = try abi.scratchReg(0, 2, .vgpr);
                                try out.print(alloc, "\tv_add_co_u32 v{d}, vcc_lo, v{d}, v{d}\n", .{
                                    address.base,
                                    base.base,
                                    offset.base,
                                });
                                try out.print(alloc, "\tv_add_co_ci_u32 v{d}, vcc_lo, v{d}, v{d}, vcc_lo\n", .{
                                    address.base + 1,
                                    base.base + 1,
                                    offset.base + 1,
                                });
                                // address = src
                                switch (src_type) {
                                    .i64 => {
                                        std.debug.assert(src.count == 2);
                                        try out.print(alloc, "\tglobal_store_b64 v[{d}:{d}], v[{d}:{d}], off\n", .{
                                            address.base,
                                            address.base + 1,
                                            src.base,
                                            src.base + 1,
                                        });
                                    },
                                    .i32, .f32 => {
                                        try out.print(alloc, "\tglobal_store_b32 v[{d}:{d}], v{d}, off\n", .{
                                            address.base,
                                            address.base + 1,
                                            src.base,
                                        });
                                    },
                                    .f16, .bf16 => {
                                        try out.print(alloc, "\tglobal_store_b16 v[{d}:{d}], v{d}, off\n", .{
                                            address.base,
                                            address.base + 1,
                                            src.base,
                                        });
                                    },
                                    .bool => {
                                        try out.print(alloc, "\tglobal_store_b8 v[{d}:{d}], v{d}, off\n", .{
                                            address.base,
                                            address.base + 1,
                                            src.base,
                                        });
                                    },
                                    else => |e| {
                                        std.debug.print("cant handle {s}\n", .{@tagName(e)});
                                        return error.NotImpl;
                                    },
                                }
                            },
                            else => return error.UnexpectedRegisterType,
                        }
                    },
                    .load_offset => |lo| {
                        const dst = try abi.regFor(lo.dst.operand);
                        const offset = switch (lo.offset) {
                            .constant => |constant| blk: {
                                const value: i64 = switch (constant) {
                                    .i64 => |v| v,
                                    .i32 => |v| v,
                                    else => return error.InvalidOffsetType,
                                };
                                const scratch = try abi.scratchReg(0, 2, .vgpr);
                                const bits: u64 = @bitCast(value);
                                const low: u32 = @truncate(bits);
                                const high: u32 = @truncate(bits >> 32);
                                try out.print(alloc, "\tv_mov_b32_e32 v{d}, {d}\n", .{ scratch.base, low });
                                try out.print(alloc, "\tv_mov_b32_e32 v{d}, {d}\n", .{ scratch.base + 1, high });
                                break :blk scratch;
                            },
                            .top => |top| try abi.regFor(top.operand),
                        };
                        const src = try abi.regFor(lo.src.operand);
                        const dst_type = type_store.get(lo.dst.type);
                        const src_type = type_store.get(lo.src.type);
                        if (src_type == .lds_ptr) {
                            // emit ds_* variant
                            const addr = try abi.scratchReg(0, 1, .vgpr);
                            // addr = base + index
                            try out.print(alloc, "\tv_add_u32 v{d}, v{d}, v{d}\n", .{ addr.base, src.base, offset.base });
                            switch (dst_type) {
                                .i64, .f64 => try out.print(alloc, "\tds_load_b64 v[{d}:{d}], v{d}\n", .{ dst.base, dst.base + 1, addr.base }),
                                .i32, .f32 => try out.print(alloc, "\tds_load_b32 v{d}, v{d}\n", .{ dst.base, addr.base }),
                                .f16, .bf16 => try out.print(alloc, "\tds_load_u16 v{d}, v{d}\n", .{ dst.base, addr.base }),
                                else => unreachable,
                            }
                            continue;
                        }
                        std.debug.assert(dst.reg_type == .vgpr);
                        // dst = *(src + offset)
                        switch (src.reg_type) {
                            .vgpr => {
                                std.debug.assert(src.count == 2);
                                std.debug.assert(offset.count == 2);
                                std.debug.assert(offset.reg_type == .vgpr);
                                const address = try abi.scratchReg(0, 2, .vgpr);
                                try out.print(alloc, "\tv_add_co_u32 v{d}, vcc_lo, v{d}, v{d}\n", .{ address.base, src.base, offset.base });
                                try out.print(alloc, "\tv_add_co_ci_u32 v{d}, vcc_lo, v{d}, v{d}, vcc_lo\n", .{ address.base + 1, src.base + 1, offset.base + 1 });
                                switch (dst_type) {
                                    .i64, .array, .instance => {
                                        std.debug.assert(dst.count == 2);
                                        try out.print(alloc, "\tglobal_load_b64 v[{d}:{d}], v[{d}:{d}], off\n", .{ dst.base, dst.base + 1, address.base, address.base + 1 });
                                    },
                                    .i32, .f32 => {
                                        std.debug.assert(dst.count == 1);
                                        try out.print(alloc, "\tglobal_load_b32 v{d}, v[{d}:{d}], off\n", .{ dst.base, address.base, address.base + 1 });
                                    },
                                    .f16, .bf16 => {
                                        std.debug.assert(dst.count == 1);
                                        try out.print(alloc, "\tglobal_load_u16 v{d}, v[{d}:{d}], off\n", .{ dst.base, address.base, address.base + 1 });
                                    },
                                    .bool => {
                                        std.debug.assert(dst.count == 1);
                                        try out.print(alloc, "\tglobal_load_u8 v{d}, v[{d}:{d}], off\n", .{ dst.base, address.base, address.base + 1 });
                                    },
                                    else => |e| {
                                        std.debug.print("cant handle {s}\n", .{@tagName(e)});
                                        return error.NotImpl;
                                    },
                                }
                            },
                            .sgpr => {
                                switch (dst_type) {
                                    .i64, .array, .f64 => {
                                        try out.print(alloc, "\tglobal_load_b64 v[{d}:{d}], v{d}, s[{d}:{d}]\n", .{
                                            dst.base,
                                            dst.base + 1,
                                            offset.base,
                                            src.base,
                                            src.base + 1,
                                        });
                                    },
                                    .i32, .f32 => {
                                        std.debug.assert(dst.count == 1);
                                        std.debug.assert(src.count == 2);
                                        try out.print(alloc, "\tglobal_load_b32 v{d}, v{d}, s[{d}:{d}]\n", .{
                                            dst.base,
                                            offset.base,
                                            src.base,
                                            src.base + 1,
                                        });
                                    },
                                    .f16, .bf16 => {
                                        std.debug.assert(dst.count == 1);
                                        std.debug.assert(src.count == 2);
                                        try out.print(alloc, "\tglobal_load_u16 v{d}, v{d}, s[{d}:{d}]\n", .{
                                            dst.base,
                                            offset.base,
                                            src.base,
                                            src.base + 1,
                                        });
                                    },
                                    .bool => {
                                        std.debug.assert(dst.count == 1);
                                        std.debug.assert(src.count == 2);
                                        try out.print(alloc, "\tglobal_load_u8 v{d}, v{d}, s[{d}:{d}]\n", .{
                                            dst.base,
                                            offset.base,
                                            src.base,
                                            src.base + 1,
                                        });
                                    },
                                    else => |e| {
                                        std.debug.print("cant handle {s}\n", .{@tagName(e)});
                                        return error.NotImpl;
                                    },
                                }
                            },
                            else => unreachable,
                        }
                    },
                    .waitcnt => |w| switch (w) {
                        .vmcnt => |count| try out.print(alloc, "\ts_waitcnt vmcnt({d})\n", .{count}),
                        .lgkmcnt => |count| try out.print(alloc, "\ts_waitcnt lgkmcnt({d})\n", .{count}),
                    },
                    .s_barrier => {
                        try out.appendSlice(alloc, "\ts_barrier\n");
                    },
                    .jump => |j| {
                        try out.print(alloc, "\ts_branch {s}_L{d}\n", .{ function.label, j.target });
                    },
                    .branch => |b| {
                        const condition = try abi.regFor(b.condition.operand);
                        std.debug.assert(condition.reg_type == .vgpr);
                        std.debug.assert(condition.count == 1);
                        const scalar_scratch = try abi.scratchReg(0, 1, .sgpr);
                        try out.print(alloc, "\tv_readfirstlane_b32 s{d}, v{d}\n", .{ scalar_scratch.base, condition.base });
                        // sets scc bit
                        try out.print(alloc, "\ts_cmp_lg_u32 s{d}, 0\n", .{scalar_scratch.base});
                        try out.print(alloc, "\ts_cbranch_scc1 {s}_L{d}\n", .{ function.label, b.then_block });
                        try out.print(alloc, "\ts_branch {s}_L{d}\n", .{ function.label, b.else_block });
                    },
                    .select => |s| {
                        const dst = try abi.regFor(s.dst.operand);
                        std.debug.assert(dst.count == 1);
                        std.debug.assert(dst.reg_type == .vgpr);
                        const condition = try abi.regFor(s.condition.operand);
                        std.debug.assert(condition.reg_type == .vgpr);
                        try out.print(alloc, "\tv_cmp_ne_u32 vcc_lo, v{d}, 0\n", .{condition.base});
                        try out.print(alloc, "v_cndmask_b32 v{d}, ", .{dst.base});
                        switch (s.else_value) {
                            .top => |top| {
                                const else_value = try abi.regFor(top.operand);
                                try out.print(alloc, "v{d}, ", .{else_value.base});
                            },
                            .constant => |c| {
                                switch (c) {
                                    .f64 => return error.NotImpl,
                                    .f32 => |value| {
                                        const bits: u32 = @bitCast(value);
                                        try out.print(alloc, "0x{x}", .{bits});
                                    },
                                    else => try out.print(alloc, "{d}, ", .{try c.valueAsIntImm()}),
                                }
                            },
                        }
                        switch (s.if_value) {
                            .top => |top| {
                                const if_value = try abi.regFor(top.operand);
                                try out.print(alloc, "v{d}, vcc_lo\n", .{if_value.base});
                            },
                            else => return error.NotImpl,
                        }
                    },
                    .unaryop => |uo| {
                        const dst = try abi.regFor(uo.dst.operand);
                        const src = try abi.regFor(uo.src.operand);
                        std.debug.assert(dst.count == 1);
                        std.debug.assert(dst.reg_type == .vgpr);
                        std.debug.assert(src.count == 1);
                        std.debug.assert(src.reg_type == .vgpr);
                        const src_type = type_store.get(uo.src.type);
                        switch (uo.op) {
                            .exp2 => {
                                switch (src_type) {
                                    .f32 => {
                                        try out.print(alloc, "\tv_exp_f32 v{d}, v{d}\n", .{ dst.base, src.base });
                                    },
                                    .bf16 => {
                                        try out.print(alloc, "\tv_lshlrev_b32 v{d}, 16, v{d}\n", .{ dst.base, src.base });
                                        try out.print(alloc, "\tv_exp_f32 v{d}, v{d}\n", .{ dst.base, dst.base });
                                        try out.print(alloc, "\tv_lshrrev_b32 v{d}, 16, v{d}\n", .{ dst.base, dst.base });
                                    },
                                    // exp2(0) => 0, exp2(1) => 1
                                    .bool, .i32 => {
                                        std.debug.print("swallowing exception from exp(bool, i32)\n", .{});
                                    },
                                    else => |e| {
                                        std.debug.print("cant handle {s}\n", .{@tagName(e)});
                                        return error.NotImpl;
                                    },
                                }
                            },
                            .sqrt => {
                                switch (src_type) {
                                    .f32 => {
                                        try out.print(alloc, "\tv_sqrt_f32 v{d}, v{d}\n", .{ dst.base, src.base });
                                    },
                                    .bf16 => {
                                        try out.print(alloc, "\tv_lshlrev_b32 v{d}, 16, v{d}\n", .{ dst.base, src.base });
                                        try out.print(alloc, "\tv_sqrt_f16 v{d}, v{d}\n", .{ dst.base, dst.base });
                                        try out.print(alloc, "\tv_lshrrev_b32 v{d}, 16, v{d}\n", .{ dst.base, dst.base });
                                    },
                                    .f16 => {
                                        try out.print(alloc, "\tv_sqrt_f16 v{d}, v{d}\n", .{ dst.base, src.base });
                                    },
                                    // sqrt(0) => 0, sqrt(1) => 1
                                    .bool => {
                                        try out.print(alloc, "\tv_mov_b32 v{d}, v{d}\n", .{ dst.base, src.base });
                                    },
                                    .i32 => {
                                        // cast bc sqrt instruction only works on floats
                                        try out.print(alloc, "\tv_cvt_f32_i32 v{d}, v{d}\n", .{ dst.base, src.base });
                                        try out.print(alloc, "\tv_sqrt_f32 v{d}, v{d}\n", .{ dst.base, dst.base });
                                        // cast back
                                        try out.print(alloc, "\tv_cvt_i32_f32 v{d}, v{d}\n", .{ dst.base, dst.base });
                                    },
                                    else => |e| {
                                        std.debug.print("cant handle {s}\n", .{@tagName(e)});
                                        return error.NotImpl;
                                    },
                                }
                            },
                            else => |e| {
                                std.debug.print("cant handle {s}\n", .{@tagName(e)});
                                return error.NotImpl;
                            },
                        }
                    },
                    .cast => |c| {
                        const dst = try abi.regFor(c.dst.operand);
                        const src = try abi.regFor(c.src.operand);
                        const dst_type = type_store.get(c.dst.type);
                        const src_type = type_store.get(c.src.type);
                        // type a -> type b
                        switch (src_type) {
                            .i32, .bool => switch (dst_type) {
                                .f32 => {
                                    try out.print(alloc, "\tv_cvt_f32_i32 v{d}, v{d}\n", .{ dst.base, src.base });
                                },
                                else => {
                                    std.debug.print("unsupported cast: {s} -> {s}\n", .{
                                        @tagName(src_type),
                                        @tagName(dst_type),
                                    });
                                    return error.UnsupportedCast;
                                },
                            },
                            .f32 => switch (dst_type) {
                                .bf16 => {
                                    const tmp = try abi.scratchReg(0, 1, .vgpr);
                                    try out.print(alloc, "\tv_bfe_u32 v{d}, v{d}, 16, 1\n", .{ tmp.base, src.base });
                                    // 32767 is a rounding trick
                                    try out.print(alloc, "\tv_add3_u32 v{d}, v{d}, v{d}, 32767\n", .{ tmp.base, src.base, tmp.base });
                                    try out.print(alloc, "\tv_lshrrev_b32 v{d}, 16, v{d}\n", .{ dst.base, tmp.base });
                                },
                                .i32 => {
                                    try out.print(alloc, "\tv_cvt_i32_f32 v{d}, v{d}\n", .{ dst.base, src.base });
                                },
                                .bool => {
                                    try out.print(alloc, "\tv_cmp_neq_f32 vcc_lo, 0, v{d}\n", .{src.base});
                                    try out.print(alloc, "\tv_cndmask_b32 v{d}, 0, 1, vcc_lo\n", .{dst.base});
                                },
                                else => {
                                    std.debug.print("unsupported cast: {s} -> {s}\n", .{
                                        @tagName(src_type),
                                        @tagName(dst_type),
                                    });
                                    return error.UnsupportedCast;
                                },
                            },
                            .bf16 => switch (dst_type) {
                                .f32 => {
                                    try out.print(alloc, "\tv_lshlrev_b32 v{d}, 16, v{d}\n", .{ dst.base, src.base });
                                },
                                else => {
                                    std.debug.print("unsupported cast: {s} -> {s}\n", .{
                                        @tagName(src_type),
                                        @tagName(dst_type),
                                    });
                                    return error.UnsupportedCast;
                                },
                            },
                            else => {
                                std.debug.print("unsupported cast: {s} -> {s}\n", .{
                                    @tagName(src_type),
                                    @tagName(dst_type),
                                });
                                return error.UnsupportedCast;
                            },
                        }
                    },
                    else => |e| {
                        std.debug.print("cant handle {s}\n", .{@tagName(e)});
                        return error.NotImpl;
                    },
                },
                else => |e| {
                    std.debug.print("cant handle {s}\n", .{@tagName(e)});
                    return error.NotImpl;
                },
            }
        }
    }
    try emitKernelFooter(out, function.label, alloc);
    const register_usage = try abi.registerUsage();
    try emitKernelDescriptor(out, function.label, register_usage, function.params.len, lds_bytes, alloc);
}

fn condForCmp(op: common.ir.CmpOp, t: TypeInfo) []const u8 {
    if (t == .f32 and op == .neq) return "neq";
    return op.condForCmp();
}

fn emitHeader(out: *std.ArrayList(u8), alloc: std.mem.Allocator) !void {
    try out.appendSlice(alloc, ".amdgcn_target \"amdgcn-amd-amdhsa--gfx1103\"\n");
    try out.appendSlice(alloc, ".amdhsa_code_object_version 6\n");
    try out.appendSlice(alloc, ".text\n");
}

fn emitKernelHeader(out: *std.ArrayList(u8), name: []const u8, alloc: std.mem.Allocator) !void {
    try out.print(alloc, ".protected {s}\n", .{name});
    try out.print(alloc, ".globl {s}\n", .{name});
    try out.appendSlice(alloc, ".p2align 8\n");
    // entry point
    try out.print(alloc, ".type {s},@function\n", .{name});
    try out.print(alloc, "{s}:\n", .{name});
}

fn emitKernelFooter(out: *std.ArrayList(u8), name: []const u8, alloc: std.mem.Allocator) !void {
    // record ELF size
    try out.print(alloc, ".L{s}_end:\n", .{name});
    try out.print(alloc, ".size {s}, .L{s}_end-{s}\n", .{ name, name, name });
}

fn emitKernelDescriptor(
    out: *std.ArrayList(u8),
    name: []const u8,
    register_usage: RegisterUsage,
    kernel_param_count: usize,
    lds_bytes: usize,
    alloc: std.mem.Allocator,
) !void {
    try out.appendSlice(alloc, "\t.p2align 6\n");
    try out.print(alloc, ".amdhsa_kernel {s}\n", .{name});
    // local data share size: shared by all threads in a wavefront
    try out.print(alloc, "\t.amdhsa_group_segment_fixed_size {d}\n", .{lds_bytes});
    // per lane scratch pad
    try out.appendSlice(alloc, "\t.amdhsa_private_segment_fixed_size 0\n");
    try out.print(alloc, "\t.amdhsa_kernarg_size {d}\n", .{kernel_param_count * 8});
    try out.appendSlice(alloc, "\t.amdhsa_user_sgpr_dispatch_ptr 1\n");
    try out.appendSlice(alloc, "\t.amdhsa_user_sgpr_kernarg_segment_ptr 1\n");
    try out.appendSlice(alloc, "\t.amdhsa_system_sgpr_workgroup_id_x 1\n");
    try out.appendSlice(alloc, "\t.amdhsa_system_sgpr_workgroup_id_y 1\n");
    try out.appendSlice(alloc, "\t.amdhsa_system_sgpr_workgroup_id_z 1\n");
    // FIXME: we should avoid hardcoding here
    try out.appendSlice(alloc, "\t.amdhsa_system_vgpr_workitem_id 2\n");
    try out.print(alloc, "\t.amdhsa_next_free_vgpr {d}\n", .{register_usage.vgpr_next});
    try out.print(alloc, "\t.amdhsa_next_free_sgpr {d}\n", .{register_usage.sgpr_next});
    try out.appendSlice(alloc, "\t.amdhsa_wavefront_size32 1\n");
    try out.appendSlice(alloc, ".end_amdhsa_kernel\n");
}

test "testing" {}
