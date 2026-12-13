const std = @import("std");
const ArrayList = std.ArrayList;
const ModuleId = @import("module.zig").ModuleId;
const TypeVarId = @import("types.zig").TypeVarId;
const TypeInfo = @import("types.zig").TypeInfo;
const TypeBindings = @import("types.zig").TypeBindings;
const TypeId = @import("types.zig").TypeId;
const TypeStore = @import("types.zig").TypeStore;
const ConstValue = @import("ir.zig").ConstValue;
const LocalId = @import("ir.zig").LocalId;
const ScopeId = @import("ir.zig").ScopeId;
const ValueRef = @import("ir.zig").ValueRef;
const BasicBlock = @import("ir.zig").BasicBlock;
const LirBasicBlock = @import("ir.zig").LirBasicBlock;
const BlockId = @import("ir.zig").BlockId;
const AllocProgram = @import("alloc.zig").AllocProgram;
const Operand = @import("alloc.zig").Operand;

pub const ParsedConstant = union(enum) {
    immediate: ConstValue,
    composite: struct {
        elements: []ValueRef,
        type: TypeId,
    },

    pub fn deinit(self: *@This(), alloc: std.mem.Allocator) void {
        switch (self.*) {
            .immediate => return,
            .composite => |comp| {
                alloc.free(comp.elements);
                // comp.type.deinit(alloc);
            },
        }
    }

    pub fn toType(self: @This(), type_store: TypeStore) TypeInfo {
        switch (self) {
            .immediate => |imm| return imm.toType(),
            .composite => |comp| return type_store.get(comp.type),
        }
    }

    pub fn clone(self: *const @This(), alloc: std.mem.Allocator) !@This() {
        return switch (self.*) {
            .immediate => |imm| .{ .immediate = imm },
            .composite => |comp| blk: {
                var elements = try alloc.alloc(ValueRef, comp.elements.len);
                errdefer alloc.free(elements);
                for (comp.elements, 0..) |elem, i| {
                    elements[i] = try elem.clone(alloc);
                }
                break :blk .{ .composite = .{
                    .elements = elements,
                    .type = comp.type,
                } };
            },
        };
    }
};

/// a function parameter its type and potentially a default value
pub const Param = struct {
    name: []const u8,
    type: TypeId,
    default: ?ParsedConstant = null,

    pub fn deinit(self: *@This(), alloc: std.mem.Allocator) void {
        alloc.free(self.name);
        // self.type.deinit(alloc);
        if (self.default) |*def| {
            def.deinit(alloc);
        }
    }
};

pub const TypeParam = struct {
    name: []const u8,
    id: TypeVarId,

    pub fn deinit(self: *@This(), alloc: std.mem.Allocator) void {
        alloc.free(self.name);
    }

    pub fn clone(self: *@This(), alloc: std.mem.Allocator) !@This() {
        return .{
            .name = try alloc.dupe(u8, self.name),
            .id = self.id,
        };
    }
};

// compiler defined variable
pub const TempId = u16;

/// we only permit 65k spills per program
pub const MemoryId = u16;

pub const FunctionType = enum {
    runtime,
    user,
};

pub const FunctionKind = enum {
    host,
    gpu_kernel,
};

pub const Capture = struct {
    name: []const u8,
    scope: ScopeId,
    source: LocalId,
    type: TypeInfo,

    pub fn deinit(self: @This(), alloc: std.mem.Allocator) void {
        alloc.free(self.name);
        self.type.deinit(alloc);
    }
};

pub const Function = struct {
    // function name
    name: []const u8,
    // asm label (`module_name`__`name`)
    label: []const u8,
    id: usize,
    // imports
    module_id: ModuleId,
    module_name: []const u8,
    // types + params
    params: []Param,
    type_params: []TypeParam,
    return_type: TypeInfo,
    // closures
    captures: ArrayList(Capture),
    parent_function_id: ?usize = null,
    // machinary
    blocks: ArrayList(BasicBlock),
    entry_block: BlockId,
    next_temp: TempId,
    next_mem: MemoryId,
    // annotation
    // store annotations directly?
    origin: FunctionType,
    kind: FunctionKind,
    is_inline: bool,
    gpu_sync: bool,

    pub fn nextTemp(self: *@This()) Operand {
        const id = self.next_temp;
        self.next_temp += 1;
        return Operand{ .temp = .{
            .id = id,
            .function_id = self.id,
        } };
    }

    pub fn nextMem(self: *@This()) Operand {
        const id = self.next_mem;
        self.next_mem += 1;
        return Operand{ .mem = .{
            .id = id,
            .function_id = self.id,
        } };
    }

    pub fn init(
        func_name: []const u8,
        id: usize,
        module_id: ModuleId,
        module_name: []const u8,
        params: []Param,
        type_params: []TypeParam,
        return_type: TypeInfo,
        origin: FunctionType,
        kind: FunctionKind,
        is_inline: bool,
        gpu_sync: bool,
        alloc: std.mem.Allocator,
    ) !@This() {
        var blocks = ArrayList(BasicBlock).empty;
        try blocks.append(alloc, BasicBlock.init(0));

        const name = try alloc.dupe(u8, func_name);
        const label = if (std.mem.eql(u8, func_name, "main"))
            try alloc.dupe(u8, "main")
        else
            try std.fmt.allocPrint(alloc, "_{s}__{s}", .{ module_name, func_name });

        return .{
            .name = name,
            .label = label,
            .id = id,
            .module_id = module_id,
            .module_name = try alloc.dupe(u8, module_name),
            .params = params,
            .type_params = type_params,
            .return_type = return_type,
            .captures = .empty,
            .blocks = blocks,
            .entry_block = 0,
            .next_temp = 0,
            .next_mem = 0,
            .origin = origin,
            .kind = kind,
            .is_inline = is_inline,
            .gpu_sync = gpu_sync,
        };
    }

    pub fn deinit(self: *@This(), alloc: std.mem.Allocator) void {
        for (self.blocks.items) |*block| {
            block.deinit(alloc);
        }
        self.blocks.deinit(alloc);
        // function metadata
        self.return_type.deinit(alloc);
        for (self.captures.items) |capture| {
            capture.deinit(alloc);
        }
        self.captures.deinit(alloc);
        alloc.free(self.name);
        for (self.params) |*param| {
            param.deinit(alloc);
        }
        alloc.free(self.params);
        for (self.type_params) |*t_param| {
            t_param.deinit(alloc);
        }
        alloc.free(self.type_params);
        // free module stuff
        alloc.free(self.label);
        alloc.free(self.module_name);
    }

    pub fn findTypeParam(self: *const @This(), name: []const u8) ?TypeParam {
        for (self.type_params) |type_param| {
            if (std.mem.eql(u8, type_param.name, name)) {
                return type_param;
            }
        }
        return null;
    }

    /// clones a generic function applying type bindings
    pub fn specialize(
        function: *const @This(),
        specialized_name: []const u8,
        specialized_id: usize,
        bindings: *TypeBindings,
        type_store: *TypeStore,
        alloc: std.mem.Allocator,
    ) !@This() {
        var params = try alloc.alloc(Param, function.params.len);
        errdefer alloc.free(params);

        for (function.params, 0..) |param, i| {
            const param_type = type_store.get(param.type);
            const concrete = try param_type.substitute(bindings, type_store, alloc);
            defer concrete.deinit(alloc);
            params[i] = .{
                .name = try alloc.dupe(u8, param.name),
                .type = try type_store.intern(concrete, alloc),
                .default = if (param.default) |d| try d.clone(alloc) else null,
            };
        }

        const return_type = try function.return_type.substitute(bindings, type_store, alloc);

        var cloned = try Function.init(
            specialized_name,
            specialized_id,
            function.module_id,
            function.module_name,
            params,
            try alloc.alloc(TypeParam, 0),
            return_type,
            function.origin,
            function.kind,
            function.is_inline,
            function.gpu_sync,
            alloc,
        );
        errdefer cloned.deinit(alloc);

        // deinit init'd stuff
        cloned.blocks.items[0].deinit(alloc);
        cloned.blocks.clearRetainingCapacity();

        for (function.blocks.items) |source| {
            var block: BasicBlock = .init(source.id);
            errdefer block.deinit(alloc);
            try block.predecessors.appendSlice(alloc, source.predecessors.items);
            try block.successors.appendSlice(alloc, source.successors.items);

            for (source.instructions.items) |*source_instruct| {
                var instruct = try source_instruct.clone(alloc);
                errdefer instruct.deinit(alloc);
                try instruct.remapInstruction(specialized_id, bindings, type_store, alloc);
                try block.instructions.append(alloc, instruct);
            }
            try cloned.blocks.append(alloc, block);
        }

        for (function.captures.items) |capture| {
            try cloned.captures.append(alloc, .{
                .name = try alloc.dupe(u8, capture.name),
                .scope = capture.scope,
                .source = capture.source,
                .type = try capture.type.substitute(bindings, type_store, alloc),
            });
        }

        cloned.entry_block = function.entry_block;
        cloned.next_temp = function.next_temp;
        cloned.next_mem = function.next_mem;

        return cloned;
    }

    pub fn getOrCreateCapture(
        self: *@This(),
        name: []const u8,
        scope: ScopeId,
        source: LocalId,
        @"type": TypeInfo,
        alloc: std.mem.Allocator,
    ) !u32 {
        for (self.captures.items, 0..) |capture, i| {
            if (capture.scope == scope and capture.source == source) {
                return @intCast(i);
            }
        }
        const index: u32 = @intCast(self.captures.items.len);
        const captured_name = try alloc.dupe(u8, name);
        const captured_type = try @"type".clone(alloc);
        try self.captures.append(alloc, .{
            .name = captured_name,
            .scope = scope,
            .source = source,
            .type = captured_type,
        });
        return index;
    }

    pub fn dumpLiveness(self: *const @This(), program: *const AllocProgram) !void {
        std.debug.print("\n{s}\n", .{self.label});
        for (self.blocks.items, program.blocks.items) |block, alloc_block| {
            std.debug.print("block{d}\n", .{block.id});
            const lines = program.lines.items[alloc_block.start..alloc_block.end];
            for (block.instructions.items, lines) |instruction, line| {
                std.debug.print("  liveout={{", .{});
                var it = line.live_out.ops.keyIterator();
                var first = true;
                while (it.next()) |operand| {
                    if (!first) std.debug.print(", ", .{});
                    operand.*.print();
                    first = false;
                }
                std.debug.print("}} | ", .{});
                try instruction.printFn();
            }
        }
    }

    pub fn lowerFunction(function: *const Function, alloc: std.mem.Allocator) !LirFunction {
        const blocks = try alloc.alloc(LirBasicBlock, function.blocks.items.len);

        for (function.blocks.items, 0..) |*block, i| {
            blocks[i] = try block.lowerBlock(alloc);
        }

        return .{
            .label = function.label,
            .origin = function.origin,
            .next_mem = function.next_mem,
            .blocks = blocks,
        };
    }
};

pub const LirFunction = struct {
    label: []const u8,
    origin: FunctionType,
    next_mem: MemoryId,
    blocks: []const LirBasicBlock,
};

pub const GpuOptions = struct {
    sync: bool = true,
};

/// exact names that python uses for reflection
pub const Decorators = struct {
    gpu: ?GpuOptions = null,
    @"inline": bool = false,
    staticmethod: bool = false,
};
