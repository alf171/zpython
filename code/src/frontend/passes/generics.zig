const std = @import("std");
const ArrayList = std.ArrayList;
const HashMap = std.HashMap;
const ModuleId = @import("common").module.ModuleId;
const BasicBlock = @import("common").ir.BasicBlock;
const ConstValue = @import("common").ir.ConstValue;
const ClassId = @import("common").class.ClassId;
const Operand = @import("common").alloc.Operand;
const TypedOperand = @import("common").alloc.TypedOperand;
const Param = @import("common").function.Param;
const ComptimeParam = @import("common").function.ComptimeParam;
const ValueRef = @import("common").function.ValueRef;
const Function = @import("common").function.Function;
const Program = @import("common").program.Program;
const Instruction = @import("common").mir.Instruction;
const TypeBindings = @import("common").types.TypeBindings;
const TypeStore = @import("common").types.TypeStore;
const TypeInfo = @import("common").types.TypeInfo;
const TypeId = @import("common").types.TypeId;

pub fn rewrite(program: *Program, alloc: std.mem.Allocator) !void {
    var pending: ArrayList(Function) = .empty;
    defer {
        for (pending.items) |*function| function.deinit(alloc);
        pending.deinit(alloc);
    }

    try rewriteFunction(program, &program.main, &pending, alloc);
    try program.functions.appendSlice(alloc, pending.items);
    pending.clearRetainingCapacity();
    var function_index: usize = 0;
    while (function_index < program.functions.items.len) : (function_index += 1) {
        const function = &program.functions.items[function_index];
        // skip generics looking for more generics
        // calls into generics should handle this scenario
        if (function.comptime_params.len > 0) continue;
        try rewriteFunction(program, function, &pending, alloc);
        try program.functions.appendSlice(alloc, pending.items);
        pending.clearRetainingCapacity();
    }
}

/// rewrite function distructively
fn rewriteFunction(
    program: *Program,
    function: *Function,
    pending: *ArrayList(Function),
    alloc: std.mem.Allocator,
) !void {
    for (function.blocks.items) |*block| {
        var new_instructions: ArrayList(Instruction) = .empty;
        try new_instructions.ensureTotalCapacity(alloc, block.instructions.items.len);
        errdefer new_instructions.deinit(alloc);
        for (block.instructions.items) |*instruction| {
            switch (instruction.*) {
                .lir => |*lir| switch (lir.*) {
                    .function_call => |*fc| {
                        switch (fc.callee) {
                            .direct => |*name| {
                                try specializeInvocation(
                                    name,
                                    program,
                                    pending,
                                    if (fc.dst) |*dst| dst else null,
                                    fc.args,
                                    fc.comptime_args,
                                    alloc,
                                );
                            },
                            else => {},
                        }
                        try new_instructions.append(alloc, instruction.*);
                    },
                    else => try new_instructions.append(alloc, instruction.*),
                },
                .gpu_launch => |*gl| {
                    try specializeInvocation(&gl.kernel, program, pending, null, gl.args, &.{}, alloc);
                    try new_instructions.append(alloc, instruction.*);
                },
                else => try new_instructions.append(alloc, instruction.*),
            }
        }
        block.instructions.deinit(alloc);
        block.instructions = new_instructions;
    }
}

fn specializeInvocation(
    callee_name: *[]const u8,
    program: *Program,
    pending: *ArrayList(Function),
    maybe_dst: ?*TypedOperand,
    args: []TypedOperand,
    comptime_args: []const ConstValue,
    alloc: std.mem.Allocator,
) !void {
    var maybe_specialized = try specializeCall(callee_name.*, program, pending, args, comptime_args, alloc);
    if (maybe_specialized) |*specialized| {
        defer specialized.deinit(alloc);
        if (maybe_dst) |dst| {
            dst.type = specialized.return_type.?;
        }

        alloc.free(callee_name.*);
        callee_name.* = specialized.takeLabel();
    }
}

const SpecializeCall = struct {
    label: ?[]const u8,
    return_type: ?TypeId,

    pub fn deinit(self: *@This(), alloc: std.mem.Allocator) void {
        if (self.label) |label| alloc.free(label);

        self.* = undefined;
    }

    pub fn takeLabel(self: *@This()) []const u8 {
        const label = self.label orelse unreachable;
        self.label = null;
        return label;
    }

    pub fn takeReturnType(self: *@This()) TypeInfo {
        const return_type = self.return_type orelse unreachable;
        self.return_type = null;
        return return_type;
    }
};

fn specializeCall(
    callee_name: []const u8,
    program: *Program,
    pending: *ArrayList(Function),
    args: []const TypedOperand,
    comptime_args: []const ConstValue,
    alloc: std.mem.Allocator,
) !?SpecializeCall {
    const callee = program.findFunction(callee_name) orelse {
        return null;
    };
    // check for generics
    var bindings: TypeBindings = .init(alloc);
    defer bindings.deinit(alloc);

    // early return if we have no generics
    if (callee.comptime_params.len == 0) {
        return null;
    }
    if (callee.params.len != args.len) {
        return error.ArgCountMismatch;
    }

    if (comptime_args.len != 0) {
        for (callee.comptime_params, comptime_args) |param, arg| {
            try bindings.put(param.id, arg);
        }
    }

    // populate
    for (callee.params, args) |param, arg| {
        try program.type_store.unify(param.type, arg.type, &bindings, alloc);
    }

    return try specializeWithBindings(callee, program, pending, &bindings, alloc);
}

fn specializeWithBindings(
    callee: *const Function,
    program: *Program,
    pending: *ArrayList(Function),
    bindings: *TypeBindings,
    alloc: std.mem.Allocator,
) anyerror!?SpecializeCall {
    if (callee.comptime_params.len == 0) return null;
    // skip specialization for generic templates
    for (callee.comptime_params) |comptime_param| {
        const bound = bindings.get(comptime_param.id) orelse {
            return null;
        };
        if (bound != .type) continue;
        const bound_type = program.type_store.get(bound.type);
        if (bound_type.containsGenericVariable(null, program.type_store)) {
            return null;
        }
    }

    const specialized_func_name = try specializeName(
        callee.name,
        callee.comptime_params,
        bindings,
        program.type_store,
        alloc,
    );
    defer alloc.free(specialized_func_name);

    // return type can be a generic class also
    const subsituted = try program.type_store.substitute(callee.return_type, bindings, alloc);
    const return_type = try specializeClassInstance(subsituted, program, alloc);

    const specialized_function: *const Function = program.findFunctionInModule(specialized_func_name, callee.module_id) orelse findFunctionIn(pending.items, specialized_func_name, callee.module_id) orelse blk: {
        // create new specialization!
        const index = pending.items.len;
        var specialized = try callee.specialize(
            specialized_func_name,
            program.functions.items.len + index + 1,
            bindings,
            &program.type_store,
            alloc,
        );
        errdefer specialized.deinit(alloc);

        try pending.append(alloc, specialized);
        try specializeOwnedFunctions(callee, index, program, pending, bindings, alloc);
        break :blk &pending.items[index];
    };

    return .{
        .label = try alloc.dupe(u8, specialized_function.label),
        .return_type = return_type,
    };
}

fn specializeOwnedFunctions(template: *const Function, parent_index: usize, program: *Program, pending: *ArrayList(Function), bindings: *TypeBindings, alloc: std.mem.Allocator) anyerror!void {
    var labels: std.StringHashMap([]const u8) = .init(alloc);
    defer {
        var values = labels.valueIterator();
        while (values.next()) |value| alloc.free(value.*);
        labels.deinit();
    }
    for (program.functions.items) |*child| {
        const parent_id = child.parent_function_id orelse continue;
        if (parent_id != template.id) continue;
        if (child.comptime_params.len == 0) continue;

        var specialized = (try specializeWithBindings(child, program, pending, bindings, alloc)) orelse return error.BadClosure;
        defer specialized.deinit(alloc);
        try labels.put(child.label, specialized.takeLabel());
    }

    try remapFunctionLabel(&pending.items[parent_index], &labels, alloc);
}

fn remapFunctionLabel(
    function: *Function,
    labels: *std.StringHashMap([]const u8),
    alloc: std.mem.Allocator,
) !void {
    for (function.blocks.items) |*block| {
        for (block.instructions.items) |*instruction| {
            switch (instruction.*) {
                .lir => |*lir| switch (lir.*) {
                    .function_ref => |*fr| {
                        const new_label = labels.get(fr.label) orelse continue;
                        alloc.free(fr.label);
                        fr.label = try alloc.dupe(u8, new_label);
                    },
                    else => {},
                },
                else => {},
            }
        }
    }
}

fn specializeClassInstance(
    id: TypeId,
    program: *Program,
    alloc: std.mem.Allocator,
) !TypeId {
    const instance = switch (program.type_store.get(id)) {
        .instance => |instance| instance,
        else => return id,
    };
    const args = instance.args orelse return id;
    if (args.len == 0) return id;

    const specialized_id = try specializeClass(program, instance.class_id, args, alloc);
    return try program.type_store.intern(.{ .instance = .{
        .class_id = specialized_id,
        .args = try alloc.alloc(ConstValue, 0),
    } }, alloc);
}

fn specializeClass(
    program: *Program,
    template_id: ClassId,
    comptime_args: []const ConstValue,
    alloc: std.mem.Allocator,
) !ClassId {
    const template = &program.classes.items[template_id];
    // check for generics
    var bindings: TypeBindings = .init(alloc);
    defer bindings.deinit(alloc);

    // concrete class doesn't need specialization
    if (template.kind.record.comptime_params.len == 0) {
        return template_id;
    }

    if (template.kind.record.comptime_params.len != comptime_args.len) {
        return error.InvalidTypeArgCount;
    }
    // Map[T, U] => T.id -> i32, U.id -> f64
    for (template.kind.record.comptime_params, comptime_args) |param, constant| {
        try bindings.put(param.id, constant);
    }

    const specialized_name = try specializeName(template.name, template.kind.record.comptime_params, &bindings, program.type_store, alloc);
    defer alloc.free(specialized_name);
    // check if specialization already exists
    for (program.classes.items) |class| {
        if (class.kind != .record) continue;
        if (class.kind.record.template_id != null and class.kind.record.template_id.? == template_id and std.mem.eql(u8, class.name, specialized_name)) {
            return class.id;
        }
    }

    const specialized_id: ClassId = @intCast(program.classes.items.len);
    // std.debug.print("specialized {s} as class_{d}\n", .{ specialized_name, specialized_id });
    const specialized = try template.kind.record.specialize(template_id, &bindings, &program.type_store, alloc);
    try program.classes.append(alloc, .{
        .id = specialized_id,
        .name = try alloc.dupe(u8, specialized_name),
        .kind = .{ .record = specialized },
    });
    return specialized_id;
}

fn specializeName(
    base_name: []const u8,
    comptime_params: []ComptimeParam,
    bindings: *TypeBindings,
    type_store: TypeStore,
    alloc: std.mem.Allocator,
) ![]const u8 {
    var out: ArrayList(u8) = .empty;
    errdefer out.deinit(alloc);

    try out.appendSlice(alloc, base_name);
    // Box[M, N] => Box__{typeof(M)}_{typeof(N)}
    try out.appendSlice(alloc, "__");

    for (comptime_params, 0..) |comptime_param, i| {
        // append _ between composite generics for better readability
        if (i != 0) try out.appendSlice(alloc, "_");

        const bound = bindings.get(comptime_param.id) orelse return error.ExpectedBinding;
        if (bound != .type) {
            try out.print(alloc, "v{s}_{d}", .{ @tagName(bound), bound.toBits() });
            continue;
        }
        const bound_type = type_store.get(bound.type);
        const type_name = try bound_type.toString(type_store, alloc);
        defer alloc.free(type_name);
        try out.appendSlice(alloc, type_name);
    }

    return out.toOwnedSlice(alloc);
}

fn findFunctionIn(functions: []const Function, function_name: []const u8, module_id: ModuleId) ?*const Function {
    for (functions) |*function| {
        if (function.module_id == module_id and std.mem.eql(u8, function.name, function_name)) {
            return function;
        }
    }
    return null;
}

pub fn dropTemplates(program: *Program, alloc: std.mem.Allocator) void {
    var write_index: usize = 0;
    for (program.functions.items, 0..) |*function, read_index| {
        if (function.comptime_params.len > 0) {
            function.deinit(alloc);
            continue;
        }

        if (read_index != write_index) {
            program.functions.items[write_index] = function.*;
        }
        write_index += 1;
    }
    program.functions.items.len = write_index;
}
