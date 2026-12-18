const std = @import("std");
const ArrayList = std.ArrayList;
pub const RegisterType = @import("register.zig").RegisterType;
pub const Function = @import("function.zig").Function;
pub const FunctionKind = @import("function.zig").FunctionKind;
pub const ClassId = @import("class.zig").ClassId;
pub const ConstValue = @import("ir.zig").ConstValue;
pub const TypedOperand = @import("alloc.zig").TypedOperand;
pub const ModuleId = @import("module.zig").ModuleId;
pub const Program = @import("program.zig").Program;

/// uninterned type variable
pub const TypeVarId = u32;

pub const TypeBindings = struct {
    bindings: std.AutoHashMap(TypeVarId, TypeInfo),

    pub fn init(alloc: std.mem.Allocator) @This() {
        return .{ .bindings = .init(alloc) };
    }

    pub fn deinit(self: *@This(), alloc: std.mem.Allocator) void {
        var it = self.bindings.valueIterator();
        while (it.next()) |t| {
            t.deinit(alloc);
        }
        self.bindings.deinit();
    }

    pub fn get(self: *const @This(), id: TypeVarId) ?TypeInfo {
        return self.bindings.get(id);
    }

    pub fn put(self: *@This(), id: TypeVarId, _type: TypeInfo) !void {
        return try self.bindings.put(id, _type);
    }

    pub fn inferReturnType(
        self: *@This(),
        program: *Program,
        function: *const Function,
        args: []const TypedOperand,
        alloc: std.mem.Allocator,
    ) !TypeInfo {
        if (function.type_params.len > 0) {
            if (function.params.len != args.len) {
                std.debug.print("mismatch in function {s}\n", .{function.name});
                return error.ArgumentCountMismatch;
            }
            for (function.params, args) |param, arg| {
                const arg_type = program.type_store.get(arg.type);
                const param_type = program.type_store.get(param.type);
                try param_type.unify(arg_type, self, program, alloc);
            }
        }
        const return_type = if (function.type_params.len > 0)
            try TypeInfo.substitute(function.return_type, self, &program.type_store, alloc)
        else
            try function.return_type.clone(alloc);
        return return_type;
    }
};

pub const ClassInstance = struct {
    class_id: ClassId,
    /// used for generics
    /// null when we have erasure
    args: ?[]const TypeId,
};

// use a pointer on element type for recursive purposes
// things like range dont know their size at comptime
pub const TypeInfo = union(enum) {
    none,
    i64,
    i32,
    f64,
    f32,
    f16,
    bf16,
    bool,
    char,
    /// size is stored in runtime header
    /// fixed size!
    array: TypeId,
    lds_ptr: TypeId,
    tuple: []const TypeId,
    iterable: TypeId,
    lazy: TypeId,
    // struct currently not needed
    ptr,
    // model a function in type system
    callable: struct {
        params: []const TypeId,
        returns: TypeId,
    },
    instance: ClassInstance,
    @"enum": ClassId,
    /// placeholder for a type resolved during specialization
    type_variable: TypeVarId,
    /// use a type as a value
    meta_type: TypeId,
    module: ModuleId,
    @"union": struct {
        members: []const TypeId,
    },
    any,

    pub fn deinit(self: @This(), alloc: std.mem.Allocator) void {
        switch (self) {
            // .array => |array| {
            //     array.element.*.deinit(alloc);
            //     alloc.destroy(@constCast(array.element));
            // },
            // .lds_ptr => |lds_ptr| {
            //     lds_ptr.element.*.deinit(alloc);
            //     alloc.destroy(@constCast(lds_ptr.element));
            // },
            .tuple => |elements| {
                alloc.free(elements);
            },
            // .iterable => |iterable| {
            //     iterable.element.*.deinit(alloc);
            //     alloc.destroy(@constCast(iterable.element));
            // },
            // .lazy => |lazy| {
            //     lazy.value.*.deinit(alloc);
            //     alloc.destroy(@constCast(lazy.value));
            // },
            .callable => |callable| {
                alloc.free(callable.params);
            },
            .instance => |instance| {
                if (instance.args) |args| {
                    alloc.free(args);
                }
            },
            .@"union" => |u| {
                alloc.free(u.members);
            },
            else => {},
        }
    }

    pub fn clone(self: @This(), alloc: std.mem.Allocator) !@This() {
        switch (self) {
            .tuple => |t| {
                const elements = try alloc.alloc(TypeId, t.len);
                errdefer alloc.free(elements);

                for (t, 0..) |elem, i| {
                    elements[i] = elem;
                }
                return .{ .tuple = elements };
            },
            .callable => |c| {
                var params = try alloc.alloc(TypeId, c.params.len);
                for (c.params, 0..) |param, i| {
                    params[i] = param;
                }
                return .{ .callable = .{
                    .params = params,
                    .returns = c.returns,
                } };
            },
            .instance => |instance| {
                if (instance.args == null) {
                    return .{ .instance = .{
                        .class_id = instance.class_id,
                        .args = null,
                    } };
                }
                var args = try alloc.alloc(TypeId, instance.args.?.len);
                var initialized: usize = 0;
                errdefer {
                    for (args[0..initialized]) |t| t.deinit(alloc);
                    alloc.free(args);
                }
                for (instance.args.?, 0..) |arg, i| {
                    args[i] = arg;
                    initialized += 1;
                }

                return .{ .instance = .{
                    .class_id = instance.class_id,
                    .args = args,
                } };
            },
            .@"union" => |u| {
                var members = try alloc.alloc(TypeId, u.members.len);
                errdefer alloc.free(members);
                for (u.members, 0..) |member, i| {
                    members[i] = member;
                }
                return .{ .@"union" = .{ .members = members } };
            },
            else => return self,
            // else => |e| {
            //     std.debug.print("clone does support {s}\n", .{@tagName(e)});
            //     return error.NotImpl;
            // },
        }
    }

    pub fn sizeOfType(self: @This(), type_store: TypeStore) !usize {
        return switch (self) {
            // instances and callables are pointers
            .i64, .array, .lds_ptr, .tuple, .ptr, .f64, .instance, .callable => 8,
            // use double for now
            .@"enum" => 8,
            .i32, .f32 => 4,
            .f16, .bf16 => 2,
            .bool, .char => 1,
            .none => 0,
            .@"union" => |u| {
                var max: usize = 0;
                for (u.members) |member_id| {
                    const member = type_store.get(member_id);
                    max = @max(max, try member.sizeOfType(type_store));
                }
                return max;
            },
            .type_variable => return error.GenericsNotLoweredProperly,
            else => |e| {
                std.debug.print("cant handle {s}\n", .{@tagName(e)});
                return error.NotImpl;
            },
        };
    }

    /// expects a indexable input type
    pub fn getElementType(typeInfo: TypeInfo, type_store: TypeStore) TypeInfo {
        return switch (typeInfo) {
            .array => |id| blk: {
                break :blk type_store.get(id);
            },
            .lds_ptr => |lds_id| blk: {
                const lds = type_store.get(lds_id);
                break :blk lds;
            },
            .iterable => |it_id| blk: {
                break :blk type_store.get(it_id);
            },
            .lazy => |lid| blk: {
                const lazy = type_store.get(lid);
                break :blk lazy.getElementType(type_store);
            },
            else => |e| {
                std.debug.print("cant handle {s}\n", .{@tagName(e)});
                unreachable;
            },
        };
    }

    pub fn isIterable(self: @This(), type_store: TypeStore) bool {
        return switch (self) {
            .array, .tuple, .iterable, .any => true,
            .lazy => |id| blk: {
                const lazy = type_store.get(id);
                break :blk lazy.isIterable(type_store);
            },
            else => false,
        };
    }

    pub fn equal(self: @This(), other: @This()) bool {
        if (std.meta.activeTag(self) != std.meta.activeTag(other)) return false;
        return switch (self) {
            .tuple => |t| std.mem.eql(TypeId, t, other.tuple),
            .@"union" => |u| std.mem.eql(TypeId, u.members, other.@"union".members),
            .instance => |i| blk: {
                if (i.class_id != other.instance.class_id) break :blk false;
                const args = i.args orelse return other.instance.args == null;
                const other_args = other.instance.args orelse return false;
                break :blk std.mem.eql(TypeId, args, other_args);
            },
            else => std.meta.eql(self, other),
        };
    }

    pub fn toRegisterType(self: @This(), function_kind: FunctionKind) RegisterType {
        return switch (function_kind) {
            .host => switch (self) {
                .f64, .f32 => .f,
                else => return .gp,
            },
            .gpu_kernel => .vgpr,
        };
    }

    pub fn toOwnedPointer(self: TypeInfo, alloc: std.mem.Allocator) !*TypeInfo {
        const ptr = try alloc.create(TypeInfo);
        ptr.* = self;
        return ptr;
    }

    pub fn replaceType(self: *@This(), t: TypeInfo, alloc: std.mem.Allocator) void {
        self.deinit(alloc);
        self.* = t;
    }

    /// verifies generics logic
    pub fn unify(self: @This(), expected: TypeInfo, bindings: *TypeBindings, program: *const Program, alloc: std.mem.Allocator) !void {
        switch (self) {
            .type_variable => |tv| {
                if (bindings.get(tv)) |resolves| {
                    if (!expected.isAssignable(resolves, program.type_store)) {
                        const lhs = try resolves.toDisplayName(program, alloc);
                        defer alloc.free(lhs);
                        const rhs = try expected.toDisplayName(program, alloc);
                        defer alloc.free(rhs);
                        std.debug.print("cant unify {s} with {s}\n", .{ lhs, rhs });
                        return error.TypeMismatch;
                    }
                    return;
                }
                try bindings.put(tv, try expected.clone(alloc));
            },
            .meta_type => |id| switch (expected) {
                .meta_type => |eid| {
                    const inner = program.type_store.get(id);
                    const e_inner = program.type_store.get(eid);
                    try inner.unify(e_inner, bindings, program, alloc);
                },
                else => {
                    const lhs = try self.toDisplayName(program, alloc);
                    defer alloc.free(lhs);
                    const rhs = try expected.toDisplayName(program, alloc);
                    defer alloc.free(rhs);
                    std.debug.print("cant unify {s} with {s}\n", .{ lhs, rhs });
                    return error.TypeMistmatch;
                },
            },
            .array => |a_id| switch (expected) {
                .array => |expected_aid| {
                    const a = program.type_store.get(a_id);
                    const expected_a = program.type_store.get(expected_aid);
                    try unify(a, expected_a, bindings, program, alloc);
                },
                else => {
                    const lhs = try self.toDisplayName(program, alloc);
                    defer alloc.free(lhs);
                    const rhs = try expected.toDisplayName(program, alloc);
                    defer alloc.free(rhs);
                    std.debug.print("cant unify {s} with {s}\n", .{ lhs, rhs });
                    return error.TypeMistmatch;
                },
            },
            .instance => |instance| switch (expected) {
                .instance => |expected_i| {
                    if (instance.class_id != expected_i.class_id) {
                        return error.TypeMismatch;
                    }
                    // instance.args catch return instead!
                    const args = instance.args orelse return;
                    const expected_args = expected_i.args orelse return error.TypeMisMatch;
                    if (args.len != expected_args.len) {
                        return error.TypeMismatch;
                    }
                    for (args, expected_args) |actual_argid, expected_argid| {
                        const actual_arg = program.type_store.get(actual_argid);
                        const expected_arg = program.type_store.get(expected_argid);
                        try unify(actual_arg, expected_arg, bindings, program, alloc);
                    }
                },
                .any => {},
                else => {
                    const lhs = try self.toDisplayName(program, alloc);
                    defer alloc.free(lhs);
                    const rhs = try expected.toDisplayName(program, alloc);
                    defer alloc.free(rhs);
                    std.debug.print("cant unify {s} with {s}\n", .{ lhs, rhs });
                    return error.TypeMistmatch;
                },
            },
            .tuple => |tuple| switch (expected) {
                .tuple => |expected_t| {
                    if (tuple.len != expected_t.len) {
                        return error.TypeMismatch;
                    }
                    for (tuple, expected_t) |t_id, e_id| {
                        const t = program.type_store.get(t_id);
                        const e = program.type_store.get(e_id);
                        try unify(t, e, bindings, program, alloc);
                    }
                },
                else => {
                    const lhs = try self.toString(program.type_store, alloc);
                    defer alloc.free(lhs);
                    const rhs = try expected.toString(program.type_store, alloc);
                    defer alloc.free(rhs);
                    std.debug.print("cant unify {s} with {s}\n", .{ lhs, rhs });
                    return error.TypeMistmatch;
                },
            },
            .callable => |callable| switch (expected) {
                .callable => |expected_c| {
                    if (callable.params.len != expected_c.params.len) {
                        return error.TypeMismatch;
                    }
                    for (callable.params, expected_c.params) |param_id, expected_param_id| {
                        const param = program.type_store.get(param_id);
                        const expected_param = program.type_store.get(expected_param_id);
                        try param.unify(expected_param, bindings, program, alloc);
                    }
                    const returns = program.type_store.get(callable.returns);
                    const expected_returns = program.type_store.get(expected_c.returns);
                    try returns.unify(expected_returns, bindings, program, alloc);
                },
                else => {
                    const lhs = try self.toString(program.type_store, alloc);
                    defer alloc.free(lhs);
                    const rhs = try expected.toString(program.type_store, alloc);
                    defer alloc.free(rhs);
                    std.debug.print("cant unify {s} with {s}\n", .{ lhs, rhs });
                    return error.TypeMistmatch;
                },
            },
            .@"union" => |u| {
                // exact equality
                if (expected == .@"union") {
                    for (expected.@"union".members) |member_id| {
                        const member = program.type_store.get(member_id);
                        try self.unify(member, bindings, program, alloc);
                    }
                    return;
                }
                // partial match
                var matched: ?TypeInfo = null;
                for (u.members) |member_id| {
                    // equal just checks tags today
                    const member = program.type_store.get(member_id);
                    if (!member.equal(expected)) {
                        continue;
                    }
                    if (matched != null) return error.AmbiguousUnify;
                    matched = member;
                }

                const member = matched orelse return error.TypeMismatch;
                try member.unify(expected, bindings, program, alloc);
            },
            else => {
                const int_cast = self == .i64 and expected == .i32 or self == .i32 and expected == .i64;
                if (!self.equal(expected) and !int_cast) {
                    const self_type = try self.toDisplayName(program, alloc);
                    defer alloc.free(self_type);
                    const expected_type = try expected.toDisplayName(program, alloc);
                    defer alloc.free(expected_type);
                    std.debug.print("expected type {s} got {s}\n", .{ self_type, expected_type });
                    return error.TypeMismatch;
                }
            },
        }
    }

    /// returns generics evaluate type
    pub fn substitute(self: @This(), bindings: *TypeBindings, type_store: *TypeStore, alloc: std.mem.Allocator) !TypeInfo {
        switch (self) {
            .type_variable => |t| {
                const actual = bindings.get(t) orelse {
                    return error.ExpectedBinding;
                };
                return try actual.clone(alloc);
            },
            .array => |id| {
                const a = type_store.get(id);
                const elem = try substitute(a, bindings, type_store, alloc);
                defer elem.deinit(alloc);
                return .{ .array = try type_store.intern(elem, alloc) };
            },
            // substitutes fields not methods
            .instance => |i| {
                const source_args = i.args orelse {
                    return .{ .instance = .{
                        .class_id = i.class_id,
                        .args = null,
                    } };
                };
                const args = try alloc.alloc(TypeId, source_args.len);
                errdefer alloc.free(args);

                for (source_args, 0..) |arg_id, index| {
                    const arg = type_store.get(arg_id);
                    const sub_arg = try arg.substitute(bindings, type_store, alloc);
                    defer sub_arg.deinit(alloc);
                    args[index] = try type_store.intern(sub_arg, alloc);
                    // initialized += 1;
                }

                return .{ .instance = .{
                    .class_id = i.class_id,
                    .args = args,
                } };
            },
            .@"union" => |u| {
                var members = try alloc.alloc(TypeId, u.members.len);
                errdefer alloc.free(members);

                for (u.members, 0..) |member_id, i| {
                    const member = type_store.get(member_id);
                    const sub_mem = try member.substitute(bindings, type_store, alloc);
                    defer sub_mem.deinit(alloc);
                    members[i] = try type_store.intern(sub_mem, alloc);
                    // initialized += 1;
                }
                return .{ .@"union" = .{ .members = members } };
            },
            .tuple => |t| {
                const elements = try alloc.alloc(TypeId, t.len);
                errdefer alloc.free(elements);

                for (t, 0..) |element_id, i| {
                    const element = type_store.get(element_id);
                    const sub_elem = try element.substitute(bindings, type_store, alloc);
                    defer sub_elem.deinit(alloc);
                    elements[i] = try type_store.intern(sub_elem, alloc);
                    // initialized += 1;
                }
                return .{ .tuple = elements };
            },
            else => return try self.clone(alloc),
        }
    }

    pub fn containsGenericVariable(self: @This(), wanted: ?TypeVarId, store: TypeStore) bool {
        return switch (self) {
            .type_variable => |found| if (wanted) |w| found == w else true,
            .array, .meta_type => |id| store.get(id).containsGenericVariable(wanted, store),
            .tuple => |elem_ids| {
                for (elem_ids) |elem_id| {
                    const elem = store.get(elem_id);
                    if (elem.containsGenericVariable(wanted, store)) return true;
                }
                return false;
            },
            .i64, .i32, .f64, .f32, .f16, .bf16, .char, .bool, .@"enum", .none, .any => false,
            .callable => |c| {
                for (c.params) |param_id| {
                    const param = store.get(param_id);
                    if (param.containsGenericVariable(wanted, store)) return true;
                }
                const returns = store.get(c.returns);
                return returns.containsGenericVariable(wanted, store);
            },
            .instance => |i| {
                if (i.args) |args| {
                    for (args) |arg_id| {
                        const arg = store.get(arg_id);
                        if (arg.containsGenericVariable(wanted, store)) return true;
                    }
                }
                return false;
            },
            .@"union" => |u| {
                for (u.members) |member_id| {
                    const member = store.get(member_id);
                    if (member.containsGenericVariable(wanted, store)) return true;
                }
                return false;
            },
            else => |e| {
                std.debug.print("cant handle {s}\n", .{@tagName(e)});
                unreachable;
            },
        };
    }

    pub fn isAssignable(actual: @This(), expected: @This(), store: TypeStore) bool {
        if (actual.equal(expected)) return true;

        // str | int -> str (all need to be assignable)
        if (actual == .@"union") {
            for (actual.@"union".members) |id| {
                const member = store.get(id);
                if (!isAssignable(member, expected, store)) return false;
            }
            return true;
        }

        // str -> str | int (single type needs to be assignable)
        if (expected == .@"union") {
            for (expected.@"union".members) |id| {
                const member = store.get(id);
                if (isAssignable(actual, member, store)) return true;
            }
        }

        return false;
    }

    pub fn toString(self: @This(), store: TypeStore, alloc: std.mem.Allocator) ![]const u8 {
        return switch (self) {
            .i64 => try alloc.dupe(u8, "i64"),
            .i32 => try alloc.dupe(u8, "i32"),
            .bool => try alloc.dupe(u8, "bool"),
            .char => try alloc.dupe(u8, "char"),
            .f64 => try alloc.dupe(u8, "f64"),
            .f32 => try alloc.dupe(u8, "f32"),
            .f16 => try alloc.dupe(u8, "f16"),
            .bf16 => try alloc.dupe(u8, "bf16"),
            .module => try alloc.dupe(u8, "module"),
            .any => try alloc.dupe(u8, "any"),
            .none => try alloc.dupe(u8, "none"),
            .@"enum" => try alloc.dupe(u8, "enum"),
            .tuple => |elem_ids| blk: {
                var out: ArrayList(u8) = .empty;
                errdefer out.deinit(alloc);
                try out.append(alloc, '_');

                for (elem_ids, 0..) |elem_id, i| {
                    const elem = store.get(elem_id);
                    const elem_string = try elem.toString(store, alloc);
                    defer alloc.free(elem_string);
                    if (i != 0) try out.appendSlice(alloc, "_");
                    try out.appendSlice(alloc, elem_string);
                }
                break :blk try out.toOwnedSlice(alloc);
            },
            .meta_type => |id| blk: {
                const inner = store.get(id);
                const elem = try inner.toString(store, alloc);
                defer alloc.free(elem);

                break :blk std.fmt.allocPrint(alloc, "type_{s}", .{elem});
            },
            .array => |id| blk: {
                const array = store.get(id);
                const elem = try array.toString(store, alloc);
                defer alloc.free(elem);

                break :blk try std.fmt.allocPrint(alloc, "array_{s}", .{elem});
            },
            .lazy => |id| blk: {
                const lazy = store.get(id);
                const elem = try lazy.toString(store, alloc);
                defer alloc.free(elem);

                break :blk try std.fmt.allocPrint(alloc, "lazy_{s}", .{elem});
            },
            .iterable => |id| blk: {
                const iterable = store.get(id);
                const elem = try iterable.toString(store, alloc);
                defer alloc.free(elem);

                break :blk try std.fmt.allocPrint(alloc, "iterable_{s}", .{elem});
            },
            .callable => |c| blk: {
                var out: ArrayList(u8) = .empty;
                errdefer out.deinit(alloc);
                try out.append(alloc, '(');
                for (c.params, 0..) |param_id, i| {
                    const param = store.get(param_id);
                    const param_string = try param.toString(store, alloc);
                    defer alloc.free(param_string);
                    try out.appendSlice(alloc, param_string);
                    if (i == 0) try out.appendSlice(alloc, ", ");
                }
                try out.appendSlice(alloc, ") -> ");
                const returns = store.get(c.returns);
                const return_string = try returns.toString(store, alloc);
                defer alloc.free(return_string);
                try out.appendSlice(alloc, return_string);
                break :blk try out.toOwnedSlice(alloc);
            },
            .type_variable => |tv| try std.fmt.allocPrint(alloc, "T{d}", .{tv}),
            .instance => |instance| blk: {
                var out: ArrayList(u8) = .empty;
                errdefer out.deinit(alloc);
                try out.appendSlice(alloc, "class_");
                const class_id = try std.fmt.allocPrint(alloc, "{d}", .{instance.class_id});
                defer alloc.free(class_id);
                try out.appendSlice(alloc, class_id);
                if (instance.args != null and instance.args.?.len > 0) {
                    try out.appendSlice(alloc, "_");
                    for (instance.args.?) |arg_id| {
                        const arg = store.get(arg_id);
                        const arg_name = try arg.toString(store, alloc);
                        defer alloc.free(arg_name);
                        try out.appendSlice(alloc, arg_name);
                    }
                }
                break :blk out.toOwnedSlice(alloc);
            },
            .@"union" => |u| blk: {
                var out: ArrayList(u8) = .empty;
                errdefer out.deinit(alloc);
                try out.appendSlice(alloc, "union_");
                for (u.members, 0..) |member_id, i| {
                    const member = store.get(member_id);
                    if (i != 0) try out.append(alloc, '_');
                    const name = try member.toString(store, alloc);
                    defer alloc.free(name);
                    try out.appendSlice(alloc, name);
                }
                break :blk out.toOwnedSlice(alloc);
            },
            else => |e| {
                std.debug.print("cannot stringify type {s}\n", .{@tagName(e)});
                return error.TypeStringNotImpl;
            },
        };
    }

    pub fn toDisplayName(self: @This(), program: *const Program, alloc: std.mem.Allocator) ![]const u8 {
        switch (self) {
            .array => |id| {
                const t = program.type_store.get(id);
                const elem = try t.toDisplayName(program, alloc);
                defer alloc.free(elem);

                return try std.fmt.allocPrint(alloc, "array[{s}]", .{elem});
            },
            .@"union" => |u| {
                var out: ArrayList(u8) = .empty;
                errdefer out.deinit(alloc);
                for (u.members, 0..) |member_id, i| {
                    const member = program.type_store.get(member_id);
                    if (i != 0) try out.append(alloc, '|');
                    const member_string = try member.toDisplayName(program, alloc);
                    defer alloc.free(member_string);
                    try out.appendSlice(alloc, member_string);
                }
                return try out.toOwnedSlice(alloc);
            },
            .instance => |instance| {
                const class = program.classes.items[instance.class_id];
                var out: ArrayList(u8) = .empty;
                errdefer out.deinit(alloc);
                try out.appendSlice(alloc, class.name);
                if (instance.args != null and instance.args.?.len > 0) {
                    try out.append(alloc, '[');
                    for (instance.args.?, 0..) |arg_id, i| {
                        const arg = program.type_store.get(arg_id);
                        if (i != 0) try out.appendSlice(alloc, ", ");
                        const name = try arg.toDisplayName(program, alloc);
                        defer alloc.free(name);
                        try out.appendSlice(alloc, name);
                    }
                    try out.append(alloc, ']');
                }
                return out.toOwnedSlice(alloc);
            },
            .tuple => |element_ids| {
                var out: ArrayList(u8) = .empty;
                errdefer out.deinit(alloc);
                try out.append(alloc, '(');
                for (element_ids, 0..) |elem_id, i| {
                    const elem = program.type_store.get(elem_id);
                    const elem_string = try elem.toString(program.type_store, alloc);
                    defer alloc.free(elem_string);
                    if (i != 0) try out.appendSlice(alloc, ", ");
                    try out.appendSlice(alloc, elem_string);
                }
                try out.append(alloc, ')');
                return try out.toOwnedSlice(alloc);
            },
            else => return try self.toString(program.type_store, alloc),
        }
    }
};

pub const TypeId = u32;

const TypeContext = struct {
    pub fn hash(_: @This(), t: TypeInfo) u64 {
        var hasher: std.hash.Wyhash = .init(0);
        std.hash.autoHashStrat(&hasher, t, .Deep);
        return hasher.final();
    }

    pub fn eql(_: @This(), a: TypeInfo, b: TypeInfo) bool {
        return a.equal(b);
    }
};

pub const TypeStore = struct {
    entries: ArrayList(TypeInfo),
    type_to_id: std.HashMapUnmanaged(TypeInfo, TypeId, TypeContext, 80),

    pub fn init(alloc: std.mem.Allocator) @This() {
        _ = alloc;
        return .{ .entries = .empty, .type_to_id = .empty };
    }

    pub fn deinit(self: *@This(), alloc: std.mem.Allocator) void {
        for (self.entries.items) |t| t.deinit(alloc);
        self.entries.deinit(alloc);
        self.type_to_id.deinit(alloc);
    }

    pub fn get(self: *const @This(), id: TypeId) TypeInfo {
        return self.entries.items[id];
    }

    pub fn intern(self: *@This(), t: TypeInfo, alloc: std.mem.Allocator) !TypeId {
        if (self.type_to_id.get(t)) |id| return id;
        const id = std.math.cast(TypeId, self.entries.items.len) orelse return error.InvalidCast;
        const t_cloned = try t.clone(alloc);
        try self.entries.append(alloc, t_cloned);
        try self.type_to_id.put(alloc, t_cloned, id);
        return id;
    }
};

test "unify + sub" {}
