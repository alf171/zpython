const std = @import("std");
const ArrayList = std.ArrayList;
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

const c = @import("python.zig").c;
pub const PyObject = c.PyObject;

// sema should be able to infer(expr) && check(expr, expected)

pub fn inferReturnType(program: *Program, function: *const Function, args: []const TypedOperand, alloc: std.mem.Allocator) !TypeInfo {
    var bindings: TypeBindings = .init(alloc);
    defer bindings.deinit(alloc);
    return try bindings.inferReturnType(program, function, args, alloc);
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

pub fn expectedArgumentType(function: *const Function, index: usize, store: TypeStore) ?TypeInfo {
    if (index >= function.params.len) return null;
    const t = store.get(function.params[index].type);
    if (t.containsGenericVariable(null, store)) return null;
    return t;
}
