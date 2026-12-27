const std = @import("std");
const ArrayList = std.ArrayList;
const HashMap = std.AutoHashMap;
const TypedOperand = @import("common").alloc.TypedOperand;
const Function = @import("common").function.Function;
const Param = @import("common").function.Param;
const Program = @import("common").program.Program;
const Instruction = @import("common").mir.Instruction;
const TypeInfo = @import("common").types.TypeInfo;
const TypeId = @import("common").types.TypeId;
const TypeStore = @import("common").types.TypeStore;
const ValueRef = @import("common").ir.ValueRef;

const GpuArgField = struct {
    offset: usize,
    layout: GpuArgLayout,
};

pub const GpuArgLayout = union(enum) {
    scalar: struct {
        size: usize,
    },
    array: struct {
        element_size: usize,
    },
    instance: struct {
        size: usize,
        fields: []GpuArgField,
    },

    pub fn deinit(self: @This(), alloc: std.mem.Allocator) void {
        switch (self) {
            .instance => |instance| {
                for (instance.fields) |field| {
                    field.layout.deinit(alloc);
                }
                alloc.free(instance.fields);
            },
            else => {},
        }
    }
};

/// sets default params
pub fn rewrite(program: *Program, alloc: std.mem.Allocator) !void {
    try rewriteFunction(program, &program.main, alloc);
    for (program.functions.items) |*function| {
        try rewriteFunction(program, function, alloc);
    }
}

fn rewriteFunction(
    program: *Program,
    function: *Function,
    alloc: std.mem.Allocator,
) !void {
    for (function.blocks.items) |*block| {
        var new_instructions: ArrayList(Instruction) = .empty;
        try new_instructions.ensureTotalCapacity(alloc, block.instructions.items.len);
        errdefer new_instructions.deinit(alloc);

        for (block.instructions.items) |*instruction| {
            if (function.kind == .gpu_kernel and instruction.* == .lir) {
                const result: ?*TypedOperand = switch (instruction.lir) {
                    .binop => |*b| blk: {
                        try prompteToBf16(&b.lhs, function, &program.type_store, &new_instructions, alloc);
                        try prompteToBf16(&b.rhs, function, &program.type_store, &new_instructions, alloc);
                        break :blk &b.dst;
                    },
                    .unaryop => |*u| blk: {
                        try prompteToBf16(&u.src, function, &program.type_store, &new_instructions, alloc);
                        break :blk &u.dst;
                    },
                    else => null,
                };
                if (result) |dst| {
                    if (program.type_store.get(dst.type) == .bf16) {
                        const original = dst.*;
                        dst.* = .{
                            .operand = function.nextTemp(),
                            .type = try program.type_store.intern(.f32, alloc),
                        };
                        try new_instructions.append(alloc, instruction.*);
                        try new_instructions.append(alloc, .{ .lir = .{ .cast = .{
                            .dst = original,
                            .src = dst.*,
                        } } });
                        continue;
                    }
                }
            }
            switch (instruction.*) {
                .gpu_launch => |gl| {
                    // emit: gpu_launch(arg_slots, arg_count, work_items, kernel_name, workgroup_size)
                    var new_args: ArrayList(TypedOperand) = .empty;
                    errdefer new_args.deinit(alloc);
                    {
                        var elements: ArrayList(ValueRef) = .empty;
                        errdefer elements.deinit(alloc);

                        var element_types: ArrayList(TypeId) = .empty;
                        defer element_types.deinit(alloc);
                        for (gl.args) |arg| {
                            const arg_type = program.type_store.get(arg.type);
                            const arg_layout = try buildGpuArgLayout(arg_type, program, alloc);
                            defer arg_layout.deinit(alloc);
                            switch (arg_layout) {
                                // emit: [value, 0]
                                .scalar => {
                                    try elements.append(alloc, .{ .top = arg });
                                    try elements.append(alloc, .{ .constant = .{ .i64 = 0 } });
                                    try elements.append(alloc, .{ .constant = .{ .i64 = 0 } });
                                    try element_types.append(alloc, try program.type_store.intern(.i64, alloc));
                                    try element_types.append(alloc, try program.type_store.intern(.i64, alloc));
                                    try element_types.append(alloc, try program.type_store.intern(.i64, alloc));
                                },
                                // [value, <byte_count>]
                                .array => |array| {
                                    try elements.append(alloc, .{ .top = arg });
                                    try element_types.append(alloc, arg.type);
                                    // const byte_count = 8 + elem_size * elem_count;
                                    // emit instructions since elem_count is only known at runtime
                                    const elem_size_value: TypedOperand = .{
                                        .operand = function.nextTemp(),
                                        .type = try program.type_store.intern(.i64, alloc),
                                    };
                                    try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                                        .dst = elem_size_value,
                                        .src = .{ .constant = .{ .i64 = @intCast(array.element_size) } },
                                    } } });
                                    const elem_count: TypedOperand = .{
                                        .operand = function.nextTemp(),
                                        .type = try program.type_store.intern(.i64, alloc),
                                    };
                                    try new_instructions.append(alloc, .{ .len = .{
                                        .dst = elem_count,
                                        .src = arg,
                                    } });
                                    const data_bytes: TypedOperand = .{
                                        .operand = function.nextTemp(),
                                        .type = try program.type_store.intern(.i64, alloc),
                                    };
                                    try new_instructions.append(alloc, .{ .lir = .{ .binop = .{
                                        .dst = data_bytes,
                                        .lhs = elem_size_value,
                                        .op = .{ .bop = .mul },
                                        .rhs = elem_count,
                                    } } });
                                    const byte_count: TypedOperand = .{
                                        .operand = function.nextTemp(),
                                        .type = try program.type_store.intern(.i64, alloc),
                                    };
                                    const eight: TypedOperand = .{
                                        .operand = function.nextTemp(),
                                        .type = try program.type_store.intern(.i64, alloc),
                                    };
                                    try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                                        .dst = eight,
                                        .src = .{ .constant = .{ .i64 = 8 } },
                                    } } });
                                    try new_instructions.append(alloc, .{ .lir = .{ .binop = .{
                                        .dst = byte_count,
                                        .lhs = data_bytes,
                                        .op = .{ .bop = .add },
                                        .rhs = eight,
                                    } } });
                                    try elements.append(alloc, .{ .top = byte_count });
                                    try element_types.append(alloc, try program.type_store.intern(.i64, alloc));
                                    try elements.append(alloc, .{ .constant = .{ .i64 = 0 } });
                                    try element_types.append(alloc, try program.type_store.intern(.i64, alloc));
                                },
                                .instance => |instance| {
                                    var list_elements: ArrayList(ValueRef) = .empty;
                                    const list_types: []u32 = try alloc.alloc(u32, 0);
                                    var list_field_count: usize = 0;
                                    defer list_elements.deinit(alloc);
                                    for (instance.fields) |field| {
                                        switch (field.layout) {
                                            .scalar => {},
                                            .array => |list| {
                                                list_field_count += 1;
                                                try list_elements.append(alloc, .{ .constant = .{
                                                    .i64 = @intCast(field.offset),
                                                } });
                                                try list_elements.append(alloc, .{ .constant = .{
                                                    .i64 = @intCast(list.element_size),
                                                } });
                                                try element_types.append(alloc, try program.type_store.intern(.i64, alloc));
                                                try element_types.append(alloc, try program.type_store.intern(.i64, alloc));
                                            },
                                            else => |e| {
                                                std.debug.print("cant handle {s}\n", .{@tagName(e)});
                                                return error.NotImpl;
                                            },
                                        }
                                    }
                                    // FIXME: CLEAN THIS CODE UP
                                    const list_fields_dst: TypedOperand = .{
                                        .operand = function.nextTemp(),
                                        .type = try program.type_store.intern(.{ .tuple = list_types }, alloc),
                                    };
                                    try new_instructions.append(alloc, .{
                                        .tuple_literal = .{
                                            .dst = list_fields_dst,
                                            .elements = try list_elements.toOwnedSlice(alloc),
                                        },
                                    });

                                    const layout_types = try alloc.alloc(u32, 3);
                                    defer alloc.free(layout_types);
                                    layout_types[0] = try program.type_store.intern(.i64, alloc);
                                    layout_types[1] = try program.type_store.intern(.i64, alloc);
                                    layout_types[2] = list_fields_dst.type;
                                    const layout_dst: TypedOperand = .{
                                        .operand = function.nextTemp(),
                                        .type = try program.type_store.intern(.{ .tuple = layout_types }, alloc),
                                    };
                                    const layout_elements = try alloc.alloc(ValueRef, 3);
                                    layout_elements[0] = .{
                                        .constant = .{ .i64 = @intCast(instance.size) },
                                    };
                                    layout_elements[1] = .{
                                        .constant = .{
                                            .i64 = @intCast(list_field_count),
                                        },
                                    };
                                    layout_elements[2] = .{
                                        .top = list_fields_dst,
                                    };
                                    try new_instructions.append(alloc, .{
                                        .tuple_literal = .{
                                            .dst = layout_dst,
                                            .elements = layout_elements,
                                        },
                                    });
                                    // FIXME: CLEAN THIS CODE UP
                                    try elements.append(alloc, .{
                                        .top = arg,
                                    });
                                    try elements.append(alloc, .{
                                        .constant = .{ .i64 = @intCast(instance.size) },
                                    });
                                    try elements.append(alloc, .{
                                        .top = layout_dst,
                                    });
                                    try element_types.append(alloc, arg.type);
                                    try element_types.append(alloc, try program.type_store.intern(.i64, alloc));
                                    try element_types.append(alloc, layout_dst.type);
                                },
                            }
                        }
                        const dst: TypedOperand = .{
                            .operand = function.nextTemp(),
                            .type = try program.type_store.intern(.{ .tuple = element_types.items }, alloc),
                        };
                        try new_instructions.append(alloc, .{
                            .tuple_literal = .{
                                .dst = dst,
                                .elements = try elements.toOwnedSlice(alloc),
                            },
                        });
                        try new_args.append(alloc, dst);
                    }
                    const arg_count: TypedOperand = .{
                        .operand = function.nextTemp(),
                        .type = try program.type_store.intern(.i64, alloc),
                    };
                    try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                        .dst = arg_count,
                        .src = .{ .constant = .{ .i64 = @intCast(gl.args.len) } },
                    } } });
                    try new_args.append(alloc, arg_count);
                    try new_args.append(alloc, gl.work_items);
                    const kernel_elements = try alloc.alloc(ValueRef, gl.kernel.len + 1);
                    const kernel_type = try alloc.alloc(TypeId, gl.kernel.len + 1);
                    defer alloc.free(kernel_type);
                    for (gl.kernel, 0..) |ch, i| {
                        kernel_elements[i] = .{ .constant = .{ .char = ch } };
                        kernel_type[i] = try program.type_store.intern(.char, alloc);
                    }
                    kernel_elements[gl.kernel.len] = .{ .constant = .{ .char = 0 } };
                    kernel_type[gl.kernel.len] = try program.type_store.intern(.char, alloc);

                    const kernel_name: TypedOperand = .{
                        .operand = function.nextTemp(),
                        .type = try program.type_store.intern(.{ .tuple = kernel_type }, alloc),
                    };
                    try new_args.append(alloc, kernel_name);
                    if (gl.workgroup_size) |ws| {
                        try new_args.append(alloc, ws);
                    } else {
                        // infer (1,1,1)
                        const ws: TypedOperand = .{
                            .operand = function.nextTemp(),
                            .type = try program.type_store.intern(.ptr, alloc),
                        };
                        try new_instructions.append(alloc, .{ .lir = .{ .move = .{
                            .dst = ws,
                            .src = .{ .constant = .none },
                        } } });
                        try new_args.append(alloc, ws);
                    }
                    try new_instructions.append(alloc, .{
                        .tuple_literal = .{
                            .dst = kernel_name,
                            .elements = kernel_elements,
                        },
                    });
                    try new_instructions.append(alloc, .{ .lir = .{ .function_call = .{
                        .dst = null,
                        .args = try new_args.toOwnedSlice(alloc),
                        .callee = .{ .direct = if (gl.sync)
                            try alloc.dupe(u8, "gpu_launch")
                        else
                            try alloc.dupe(u8, "gpu_enqueue") },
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

fn prompteToBf16(src: *TypedOperand, function: *Function, type_store: *TypeStore, instruction: *ArrayList(Instruction), alloc: std.mem.Allocator) !void {
    if (type_store.get(src.type) != .bf16) {
        return;
    }
    const dst: TypedOperand = .{
        .operand = function.nextTemp(),
        .type = try type_store.intern(.f32, alloc),
    };
    try instruction.append(alloc, .{ .lir = .{ .cast = .{
        .dst = dst,
        .src = src.*,
    } } });
    src.* = dst;
}

/// assemble arg to transfer to gpu
fn buildGpuArgLayout(type_info: TypeInfo, program: *Program, alloc: std.mem.Allocator) !GpuArgLayout {
    return switch (type_info) {
        .i64, .i32, .callable => .{ .scalar = .{ .size = try type_info.sizeOfType(program.type_store) } },
        .array => |id| blk: {
            const array = program.type_store.get(id);
            break :blk .{ .array = .{ .element_size = try array.sizeOfType(program.type_store) } };
        },
        .fixed_array => return error.Unsupported,
        .instance => |instance| {
            for (program.classes.items) |class| {
                if (class.id == instance.class_id) {
                    var fields = try alloc.alloc(GpuArgField, class.kind.record.fields.items.len);
                    var initialized: usize = 0;
                    errdefer {
                        for (fields[0..initialized]) |field| {
                            field.layout.deinit(alloc);
                        }
                        alloc.free(fields);
                    }
                    for (class.kind.record.fields.items, 0..) |field, i| {
                        const field_type = try class.kind.record.resolveFieldType(&field, instance, &program.type_store, alloc);
                        defer field_type.deinit(alloc);
                        fields[i] = .{
                            .offset = try class.kind.record.resolveOffset(instance, i, program, alloc),
                            .layout = try buildGpuFieldLayout(field_type, program, alloc),
                        };
                        initialized += 1;
                    }
                    return .{ .instance = .{
                        .size = try class.kind.record.resolveOffset(instance, class.kind.record.fields.items.len, program, alloc),
                        .fields = fields,
                    } };
                }
            }
            return error.CantFindClass;
        },
        else => |e| {
            std.debug.print("cant handle passing {s} to the gpu\n", .{@tagName(e)});
            return error.NotImpl;
        },
    };
}

/// check if field needs a pointer of copy bytes
fn buildGpuFieldLayout(t: TypeInfo, program: *Program, alloc: std.mem.Allocator) anyerror!GpuArgLayout {
    if (!t.isStoredInline(program)) {
        return try buildGpuArgLayout(t, program, alloc);
    }

    if (t == .fixed_array) {
        switch (program.type_store.get(t.fixed_array.element)) {
            .i32, .i64, .f32, .f64, .f16, .bf16, .bool, .char => {},
            else => return error.Unsupported,
        }
        return .{ .scalar = .{ .size = try t.sizeOfType(program.type_store) } };
    }

    const layout = try buildGpuArgLayout(t, program, alloc);
    defer layout.deinit(alloc);
    for (layout.instance.fields) |field| {
        if (field.layout != .scalar) return error.Unsupported;
    }
    return .{ .scalar = .{ .size = layout.instance.size } };
}
