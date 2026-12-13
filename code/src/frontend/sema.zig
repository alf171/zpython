const std = @import("std");
const Function = @import("common").function.Function;
const Program = @import("common").program.Program;
const TypeInfo = @import("common").types.TypeInfo;
const TypeBindings = @import("common").types.TypeBindings;
const TypedOperand = @import("common").alloc.TypedOperand;

pub fn inferReturnType(program: *Program, function: *const Function, args: []const TypedOperand, alloc: std.mem.Allocator) !TypeInfo {
    var bindings: TypeBindings = .init(alloc);
    defer bindings.deinit(alloc);
    return try bindings.inferReturnType(program, function, args, alloc);
}
