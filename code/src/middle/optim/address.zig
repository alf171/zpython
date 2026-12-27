const std = @import("std");
// const ArrayList = std.ArrayList;
// const HashMap = std.AutoHashMap;

// const Block = @import("common").ir.BasicBlock;
const Function = @import("common").function.Function;
const Program = @import("common").program.Program;
// const AllocProgram = @import("common").alloc.AllocProgram;
// const Operand = @import("common").alloc.Operand;
// const RegisterOperands = @import("common").alloc.RegisterOperands;
// const LocalId = @import("common").ir.LocalId;
// const Instruction = @import("common").mir.Instruction;
// const SeenValue = @import("common").ir.SeenValue;
// const TypeId = @import("common").types.TypeId;
// const TypeInfo = @import("common").types.TypeInfo;
const TypeStore = @import("common").types.TypeStore;

/// perform address folding (some platform specific logic?)
pub fn run(program: *Program, alloc: std.mem.Allocator) !void {
    try runFunction(&program.main, program.type_store, alloc);
    for (program.functions.items) |*function| {
        try runFunction(function, program.type_store, alloc);
    }
}

fn runFunction(function: *Function, type_store: TypeStore, alloc: std.mem.Allocator) !void {
    _ = type_store;
    _ = alloc;
    for (function.blocks.items) |*block| {
        _ = block;
    }
}
