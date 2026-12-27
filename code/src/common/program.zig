const std = @import("std");
const debugPrint = std.debug.print;
const ArrayList = std.ArrayList;
const BasicBlock = @import("ir.zig").BasicBlock;
const ClassInfo = @import("class.zig").ClassInfo;
const Function = @import("function.zig").Function;
const LirFunction = @import("function.zig").LirFunction;
const FunctionType = @import("function.zig").FunctionType;
const Param = @import("function.zig").Param;
const ComptimeParam = @import("function.zig").ComptimeParam;
const TypeStore = @import("types.zig").TypeStore;
const Operand = @import("alloc.zig").Operand;
const TypeInfo = @import("types.zig").TypeInfo;
const ModuleId = @import("module.zig").ModuleId;

pub const Program = struct {
    main: Function,
    functions: ArrayList(Function),
    classes: ArrayList(ClassInfo),
    type_store: TypeStore,

    pub fn init(module_id: ModuleId, module_name: []const u8, alloc: std.mem.Allocator) !Program {
        var type_store: TypeStore = .init(alloc);
        const params = try alloc.alloc(Param, 0);
        const type_params = try alloc.alloc(ComptimeParam, 0);
        return .{
            .main = try Function.init(
                "main",
                0,
                module_id,
                module_name,
                params,
                type_params,
                try type_store.intern(.i32, alloc),
                .user,
                .host,
                false,
                false,
                alloc,
            ),
            .functions = .empty,
            .classes = .empty,
            .type_store = type_store,
        };
    }

    pub fn deinit(self: *@This(), alloc: std.mem.Allocator) void {
        self.main.deinit(alloc);
        for (self.functions.items) |*func| {
            func.deinit(alloc);
        }
        self.functions.deinit(alloc);
        for (self.classes.items) |*class| {
            class.deinit(alloc);
        }
        self.classes.deinit(alloc);
        self.type_store.deinit(alloc);
    }

    pub fn print(self: @This()) !void {
        for (self.functions.items) |function| {
            const return_type = self.type_store.get(function.return_type);
            debugPrint("\n{s} -> {s}:\n", .{ function.name, @tagName(return_type) });
            for (function.blocks.items) |block| {
                debugPrint("block{d}:\n", .{block.id});

                for (block.instructions.items) |*instruction| {
                    debugPrint("  ", .{});
                    try instruction.printFn();
                }
            }
        }
        const main_return_type = self.type_store.get(self.main.return_type);
        debugPrint("\n{s} -> {s}:\n", .{ self.main.name, @tagName(main_return_type) });
        for (self.main.blocks.items) |block| {
            debugPrint("block{d}:\n", .{block.id});

            for (block.instructions.items) |*instruction| {
                debugPrint("  ", .{});
                try instruction.printFn();
            }
        }
    }

    /// O(n) scan for function
    pub fn findFunction(program: *const Program, function_label: []const u8) ?*Function {
        for (program.functions.items) |*function| {
            if (std.mem.eql(u8, function.label, function_label)) {
                return function;
            }
        }
        return null;
    }

    // prefer over `findFunction` due to scoping to a module
    pub fn findFunctionInModule(program: *const Program, function_name: []const u8, module_id: ModuleId) ?*Function {
        for (program.functions.items) |*function| {
            if (function.module_id == module_id and std.mem.eql(u8, function.name, function_name)) {
                return function;
            }
        }
        return null;
    }

    pub fn lowerProgram(program: *const Program, alloc: std.mem.Allocator) !LirProgram {
        var functions: ArrayList(LirFunction) = .empty;
        try functions.append(alloc, try program.main.lowerFunction(alloc));
        for (program.functions.items) |*function| {
            if (function.kind != .host) continue;
            // we should consider dropping elsewhere hmm
            if (function.flags.is_inline) continue;
            try functions.append(alloc, try function.lowerFunction(alloc));
        }
        return .{
            .functions = try functions.toOwnedSlice(alloc),
            .type_store = program.type_store,
        };
    }
};

pub const LirProgram = struct {
    // the first function is main
    functions: []const LirFunction,
    type_store: TypeStore,
};
