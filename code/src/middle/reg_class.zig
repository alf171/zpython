const std = @import("std");
const Function = @import("common").function.Function;
const Program = @import("common").program.Program;
const Operand = @import("common").alloc.Operand;
const TypeStore = @import("common").types.TypeStore;
const RegisterType = @import("common").register.RegisterType;
const RegisterClass = @import("common").register.RegisterClass;
const RegisterClasses = @import("common").register.RegisterClasses;

/// going to select RegisterType in its own pass via a Map<Op, RegType> result
pub fn classify(program: Program, alloc: std.mem.Allocator) !RegisterClasses {
    var res: RegisterClasses = .init(alloc);
    try classifyFunction(program.main, &res, program.type_store);
    for (program.functions.items) |function| {
        try classifyFunction(function, &res, program.type_store);
    }
    return res;
}

pub fn classifyFunction(
    function: Function,
    classes: *RegisterClasses,
    type_store: TypeStore,
) !void {
    for (function.blocks.items) |block| {
        for (block.instructions.items) |instruction| {
            const define = instruction.getDefines() orelse continue;

            const value = switch (define) {
                .top => |top| top,
                .local => continue,
            };

            const value_type = type_store.get(value.type);
            const register_class: RegisterClass = switch (function.kind) {
                .host => .{
                    .type = value_type.toRegisterType(.host),
                    .count = 1,
                },
                .gpu_kernel => switch (instruction) {
                    .function_param => .{
                        .type = .sgpr,
                        .count = @intCast((try value_type.sizeOfType(type_store) + 3) / 4),
                    },
                    else => .{
                        .type = .vgpr,
                        .count = @intCast((try value_type.sizeOfType(type_store) + 3) / 4),
                    },
                },
            };
            try classes.put(value.operand, register_class);
        }
    }
}
