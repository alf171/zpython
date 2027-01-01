const std = @import("std");
const CpuAbi = @import("backend").CpuAbi;
const IrProgram = @import("common").program.Program;
const Copy = @import("common").mir.Copy;
const Function = @import("common").function.Function;
const TypedOperand = @import("common").alloc.TypedOperand;
const Operand = @import("common").alloc.Operand;
const Instruction = @import("common").mir.Instruction;
const IGraph = @import("igraph.zig").IGraph;
const PhysicalReg = @import("common").ir.PhysicalReg;
const TypeStore = @import("common").types.TypeStore;

pub fn apply(ir_program: *IrProgram, abi: CpuAbi, alloc: std.mem.Allocator) !void {
    try applyFunction(&ir_program.main, abi, &ir_program.type_store, alloc);
    for (ir_program.functions.items) |*function| {
        // only color cpu abi for now
        if (function.kind == .gpu_kernel)
            continue;
        try applyFunction(function, abi, &ir_program.type_store, alloc);
    }
}

pub fn applyFunction(function: *Function, abi: CpuAbi, type_store: *TypeStore, alloc: std.mem.Allocator) !void {
    for (function.blocks.items) |*block| {
        var new_instructions: std.ArrayList(Instruction) = .empty;
        try new_instructions.ensureTotalCapacity(alloc, block.instructions.items.len);
        errdefer new_instructions.deinit(alloc);

        for (block.instructions.items) |*instruction| {
            switch (instruction.*) {
                .lir => |lir| switch (lir) {
                    .function_return => |fr| {
                        if (fr.value) |src_op| {
                            const rt = type_store.get(function.return_type);
                            const reg: TypedOperand = .{
                                .operand = .{ .reg = abi.getFunctionReturn(rt) },
                                .type = function.return_type,
                            };
                            try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                                .dst = reg,
                                .src = .{ .top = src_op },
                            } } });
                            // emits branch with proper coloring
                            try new_instructions.append(alloc, .{ .lir = .{
                                .function_return = .{ .value = reg },
                            } });
                        } else {
                            // emits branch
                            try new_instructions.append(alloc, instruction.*);
                        }
                        instruction.deinit(alloc);
                        instruction.* = .unkown;
                    },
                    .function_call => |fc| {
                        var copies = try alloc.alloc(Copy, fc.args.len);
                        errdefer alloc.free(copies);
                        // place new args to ensure proper coloring / interference
                        var args = try alloc.alloc(TypedOperand, fc.args.len);
                        errdefer alloc.free(args);
                        for (fc.args, 0..) |arg, i| {
                            const arg_type = type_store.get(arg.type);
                            const reg: Operand = .{
                                .reg = try abi.paramRegFor(i, arg_type.toRegisterType(function.kind)),
                            };
                            copies[i] = .{
                                .dst = .{ .operand = reg, .type = arg.type },
                                .src = arg.operand,
                            };
                            args[i] = .{ .operand = reg, .type = arg.type };
                        }
                        try new_instructions.append(alloc, .{ .parallel_copy = .{
                            .copies = copies,
                        } });
                        // jumps to function
                        const dst: ?TypedOperand = if (fc.dst) |d| .{
                            .operand = .{ .reg = abi.getFunctionReturn(type_store.get(d.type)) },
                            .type = d.type,
                        } else null;
                        try new_instructions.append(alloc, .{
                            .lir = .{
                                .function_call = .{
                                    // dst wont be used but its need for coloring
                                    .dst = dst,
                                    .callee = try fc.callee.clone(alloc),
                                    .args = args,
                                },
                            },
                        });
                        if (fc.dst) |d| {
                            try new_instructions.append(alloc, .{ .lir = .{
                                .move = .{
                                    .dst = d,
                                    .src = .{ .top = .{
                                        .operand = .{ .reg = abi.getFunctionReturn(type_store.get(d.type)) },
                                        .type = d.type,
                                    } },
                                },
                            } });
                        }
                        instruction.deinit(alloc);
                        instruction.* = .unkown;
                    },
                    else => try new_instructions.append(alloc, instruction.*),
                },
                .function_param => |fp| {
                    const dst_type = type_store.get(fp.dst.type);
                    const reg = try abi.paramRegFor(fp.index, dst_type.toRegisterType(function.kind));
                    try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                        .dst = fp.dst,
                        .src = .{ .top = .{
                            .operand = .{
                                .reg = reg,
                            },
                            .type = fp.dst.type,
                        } },
                    } } });
                    instruction.deinit(alloc);
                    instruction.* = .unkown;
                },
                else => try new_instructions.append(alloc, instruction.*),
            }
        }
        block.instructions.deinit(alloc);
        block.instructions = new_instructions;
    }
}
