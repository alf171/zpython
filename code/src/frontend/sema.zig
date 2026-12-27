const std = @import("std");
const ArrayList = std.ArrayList;
const IrBuilder = @import("ir_builder.zig").IrBuilder;
const Function = @import("common").function.Function;
const Program = @import("common").program.Program;
const TypeInfo = @import("common").types.TypeInfo;
const TypeBindings = @import("common").types.TypeBindings;
const TypedOperand = @import("common").alloc.TypedOperand;
const TypeId = @import("common").types.TypeId;
const TypeStore = @import("common").types.TypeStore;
const ParsedConstant = @import("common").function.ParsedConstant;
const getPyType = @import("python.zig").getPyType;
const ConstValue = @import("common").ir.ConstValue;
const ValueRef = @import("common").ir.ValueRef;
const diagnostics = @import("diagnostics.zig");

const c = @import("python.zig").c;
pub const PyObject = c.PyObject;

// sema should be able to infer(expr) && check(expr, expected)

pub fn inferReturnType(program: *Program, function: *const Function, args: []const TypedOperand, alloc: std.mem.Allocator) !TypeId {
    var bindings: TypeBindings = .init(alloc);
    defer bindings.deinit(alloc);
    return try bindings.inferReturnType(program, function, args, alloc);
}

// Assign(
//     targets=[Subscript(
//         value=Name(id="stride"),
//         slice=Name(id="axis")
//     )],
//     value=Constant(value=0)
// )
pub fn inferAssignmentType(lhs: *PyObject, ir_builder: *IrBuilder) ?TypeInfo {
    if (!std.mem.eql(u8, getPyType(lhs), "Subscript")) return null;
    const base = c.PyObject_GetAttrString(lhs, "value") orelse return null;
    defer c.Py_DecRef(base);
    if (!std.mem.eql(u8, getPyType(base), "Name")) return null;
    const id = c.PyObject_GetAttrString(base, "id") orelse return null;
    defer c.Py_DecRef(id);
    const name = c.PyUnicode_AsUTF8(id);
    const container = ir_builder.lookupLocalType(std.mem.span(name)) orelse return null;
    return switch (container) {
        .array, .lds_ptr => |elem| ir_builder.program.type_store.get(elem),
        .fixed_array => |fa| ir_builder.program.type_store.get(fa.element),
        else => null,
    };
}

pub fn parseConstant(
    value_obj: *PyObject,
    expected_type: ?TypeInfo,
    type_store: *TypeStore,
    alloc: std.mem.Allocator,
) !ParsedConstant {
    const value_type = getPyType(value_obj);
    if (value_obj == c.Py_None()) {
        return .{ .immediate = .none };
    } else if (std.mem.eql(u8, value_type, "int")) {
        const value: ConstValue = .{ .i64 = c.PyLong_AsLong(value_obj) };
        return .{ .immediate = try value.coherce(expected_type, type_store.*, alloc) };
    } else if (std.mem.eql(u8, value_type, "float")) {
        const value: ConstValue = .{ .f64 = c.PyFloat_AsDouble(value_obj) };
        return .{ .immediate = try value.coherce(expected_type, type_store.*, alloc) };
    } else if (std.mem.eql(u8, value_type, "bool")) {
        const value: ConstValue = .{ .bool = c.PyObject_IsTrue(value_obj) == 1 };
        return .{ .immediate = try value.coherce(expected_type, type_store.*, alloc) };
    } else if (std.mem.eql(u8, value_type, "str")) {
        var raw_len: isize = 0;
        const raw = c.PyUnicode_AsUTF8AndSize(value_obj, &raw_len);
        std.debug.assert(raw != null);
        const bytes = raw[0..@intCast(raw_len)];

        if (expected_type) |t| {
            if (t == .char) {
                std.debug.assert(bytes.len == 1);
                return .{ .immediate = .{ .char = bytes[0] } };
            }
        }

        return try makeStringLiteral(bytes, type_store, alloc);
    }
    std.debug.print("cant handle {s}\n", .{value_type});
    return error.TypeNotImpl;
}

pub fn makeStringLiteral(bytes: []const u8, type_store: *TypeStore, alloc: std.mem.Allocator) !ParsedConstant {
    var elements: ArrayList(ValueRef) = .empty;
    // var element_types: ArrayList(TypeInfo) = .empty;
    for (bytes) |char| {
        try elements.append(alloc, .{ .constant = .{
            .char = char,
        } });
        // try element_types.append(alloc, .char);
    }
    // null terminator
    try elements.append(alloc, .{ .constant = .{
        .char = 0,
    } });
    // try element_types.append(alloc, .char);

    const t: TypeInfo = .{
        .array = try type_store.intern(.char, alloc),
    };

    return .{ .composite = .{
        .elements = try elements.toOwnedSlice(alloc),
        .type = try type_store.intern(t, alloc),
    } };
}

// pub fn emitResolvedCall(
//     function: *const Function,
//     comptime_args: []const ConstValue,
//     type_store: *TypeStore,
//     alloc: std.mem.Allocator,
// ) TypeId {
//     var bindings: TypeBindings = .init(alloc);
//     defer bindings.deinit(alloc);
//
//     if (comptime_args) |arg| {
//         _ = arg;
//         // for (function.type_params, comptime_args) |
//     }
// }

pub fn resolveCallReturnType(function: *const Function, args: []const TypedOperand, comptime_args: []const ConstValue, program: *Program, alloc: std.mem.Allocator) !TypeId {
    if (function.kind == .gpu_kernel) return program.type_store.intern(.none, alloc);
    var bindings: TypeBindings = .init(alloc);
    defer bindings.deinit(alloc);
    if (comptime_args.len > 0) {
        if (function.comptime_params.len != comptime_args.len) {
            return error.InvalidComptimeArgs;
        }
        for (function.comptime_params, comptime_args) |param, comptime_arg| {
            try bindings.put(param.id, comptime_arg);
        }
    }
    return try bindings.inferReturnType(program, function, args, alloc);
}

pub fn expectedArgumentType(function: *const Function, index: usize, bindings: *TypeBindings, store: *TypeStore, alloc: std.mem.Allocator) !?TypeInfo {
    if (index >= function.params.len) return null;
    const id = store.substitute(function.params[index].type, bindings, alloc) catch |err| switch (err) {
        error.ExpectedBinding => return null,
        else => return err,
    };
    return store.get(id);
}

pub fn coerceOperand(
    value: TypedOperand,
    expected_type: ?TypeInfo,
    ir_builder: *IrBuilder,
    alloc: std.mem.Allocator,
) !TypedOperand {
    const expected = expected_type orelse return value;

    const store = &ir_builder.program.type_store;
    const actual = store.get(value.type);
    const widening = expected == .i64 and actual == .i32;
    const narrowing = expected == .i32 and actual == .i64;
    if (widening or narrowing) {
        const dst: TypedOperand = .{
            .operand = ir_builder.nextTemp(),
            .type = try store.intern(expected, alloc),
        };

        try ir_builder.emit(.{ .lir = .{ .cast = .{
            .dst = dst,
            .src = value,
        } } }, alloc);
        return dst;
    }

    return value;
}

pub fn unifyOrReport(ir_builder: *IrBuilder, actual_id: TypeId, expected_id: TypeId, bindings: *TypeBindings, stmt: *PyObject, alloc: std.mem.Allocator) !void {
    const type_store = &ir_builder.program.type_store;
    type_store.unify(expected_id, actual_id, bindings, alloc) catch |err| {
        if (err != error.TypeMismatch) return err;
        const actual = try type_store.get(actual_id).toDisplayName(&ir_builder.program, alloc);
        defer alloc.free(actual);
        const expected = try type_store.get(expected_id).toDisplayName(&ir_builder.program, alloc);
        defer alloc.free(expected);
        diagnostics.report(stmt, ir_builder.current_file, "expected {s}, got {s}", .{ expected, actual });
        return error.DiagnosticReported;
    };
}
