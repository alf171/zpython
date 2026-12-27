const std = @import("std");
const ArrayList = std.ArrayList;
const ComptimeParam = @import("function.zig").ComptimeParam;
const TypeInfo = @import("types.zig").TypeInfo;
const TypeBindings = @import("types.zig").TypeBindings;
const TypeStore = @import("types.zig").TypeStore;
const TypeId = @import("types.zig").TypeId;
const ClassInstance = @import("types.zig").ClassInstance;
const Program = @import("program.zig").Program;
// classes hold methods and fields
pub const ClassId = u32;

pub const Field = struct {
    name: []const u8,
    type: TypeId,
};

pub const Method = struct {
    name: []const u8,
    function_label: []const u8,
    function_id: usize,
    is_static: bool,

    pub fn deinit(self: *@This(), alloc: std.mem.Allocator) void {
        alloc.free(self.name);
        alloc.free(self.function_label);
    }

    pub fn clone(self: @This(), alloc: std.mem.Allocator) !@This() {
        return .{
            .name = try alloc.dupe(u8, self.name),
            .function_label = try alloc.dupe(u8, self.function_label),
            .function_id = self.function_id,
            .is_static = self.is_static,
        };
    }
};

pub const EnumMember = struct {
    name: []const u8,
    value: i64,

    pub fn deinit(self: @This(), alloc: std.mem.Allocator) void {
        alloc.free(self.name);
    }
};

pub const EnumInfo = struct {
    members: ArrayList(EnumMember),

    pub fn findMember(self: @This(), name: []const u8) ?EnumMember {
        for (self.members.items) |memeber| {
            if (std.mem.eql(u8, name, memeber.name)) {
                return memeber;
            }
        }
        return null;
    }

    pub fn deinit(self: *@This(), alloc: std.mem.Allocator) void {
        for (self.members.items) |member| {
            member.deinit(alloc);
        }
        self.members.deinit(alloc);
    }
};

pub const RecordFlags = packed struct {
    is_struct: bool = false,
};

pub const RecordInfo = struct {
    comptime_params: []ComptimeParam,
    fields: ArrayList(Field),
    methods: ArrayList(Method),
    base_class: ?ClassId,
    flags: RecordFlags,
    // if class was derrived from specialization
    template_id: ?ClassId = null,

    pub fn init(comptime_params: []ComptimeParam, base_class: ?ClassId, flags: RecordFlags) @This() {
        return .{
            .comptime_params = comptime_params,
            .fields = .empty,
            .methods = .empty,
            .base_class = base_class,
            .flags = flags,
        };
    }

    pub fn deinit(self: *@This(), alloc: std.mem.Allocator) void {
        for (self.comptime_params) |*comptime_param| {
            comptime_param.deinit(alloc);
        }
        alloc.free(self.comptime_params);
        for (self.fields.items) |*field| {
            alloc.free(field.name);
        }
        self.fields.deinit(alloc);
        for (self.methods.items) |*method| {
            method.deinit(alloc);
        }
        self.methods.deinit(alloc);
    }

    // O(n) scan for field
    pub fn findField(self: *@This(), name: []const u8) ?*Field {
        for (self.fields.items) |*field| {
            if (std.mem.eql(u8, field.name, name)) {
                return field;
            }
        }
        return null;
    }

    pub fn findFieldIdx(self: *const @This(), name: []const u8) ?usize {
        for (self.fields.items, 0..) |field, i| {
            if (std.mem.eql(u8, field.name, name)) {
                return i;
            }
        }
        return null;
    }

    // O(n) scan for method
    pub fn findMethod(self: *@This(), name: []const u8) ?*Method {
        for (self.methods.items) |*method| {
            if (std.mem.eql(u8, method.name, name)) {
                return method;
            }
        }
        return null;
    }

    pub fn specialize(
        self: *const @This(),
        template_id: ClassId,
        bindings: *TypeBindings,
        type_store: *TypeStore,
        alloc: std.mem.Allocator,
    ) !@This() {
        var res = init(
            try alloc.alloc(ComptimeParam, 0),
            self.base_class,
            self.flags,
        );
        errdefer res.deinit(alloc);

        res.template_id = template_id;
        for (self.fields.items) |field| {
            const id = try type_store.substitute(field.type, bindings, alloc);
            try res.fields.append(alloc, .{
                .name = try alloc.dupe(u8, field.name),
                .type = id,
            });
        }
        for (self.methods.items) |method| {
            try res.methods.append(alloc, try method.clone(alloc));
        }
        return res;
    }

    pub fn resolveFieldType(
        self: *const @This(),
        field: *const Field,
        instance: ClassInstance,
        type_store: *TypeStore,
        alloc: std.mem.Allocator,
    ) !TypeInfo {
        const field_type = type_store.get(field.type);
        if (self.comptime_params.len == 0 or !field_type.containsGenericVariable(null, type_store.*)) {
            return try field_type.clone(alloc);
        }

        const args = instance.args orelse return error.ErasedTypeAccess;
        if (self.comptime_params.len != args.len) {
            return error.InvalidTypeArgCount;
        }

        var bindings: TypeBindings = .init(alloc);
        defer bindings.deinit(alloc);
        for (self.comptime_params, args) |comptime_param, constant| {
            try bindings.put(comptime_param.id, constant);
        }

        const id = try type_store.substitute(field.type, &bindings, alloc);
        return try type_store.get(id).clone(alloc);
    }

    pub fn resolveOffset(
        self: *const @This(),
        instance: ClassInstance,
        field_index: usize,
        program: *Program,
        alloc: std.mem.Allocator,
    ) !usize {
        var offset: usize = 0;
        if (self.base_class) |base_id| {
            const base = &program.classes.items[base_id].kind.record;
            if (base.comptime_params.len != 0) {
                return error.GenericInheritanceNotSupported;
            }
            offset = try base.resolveOffset(
                .{ .class_id = base_id, .args = &.{} },
                base.fields.items.len,
                program,
                alloc,
            );
        }
        for (self.fields.items[0..field_index]) |*field| {
            const t = try self.resolveFieldType(field, instance, &program.type_store, alloc);
            defer t.deinit(alloc);

            if (t == .instance) {
                const nested = program.classes.items[t.instance.class_id].kind.record;
                if (nested.flags.is_struct) {
                    offset += try nested.resolveOffset(t.instance, nested.fields.items.len, program, alloc);
                    continue;
                }
            }
            offset += try t.sizeOfType(program.type_store);
        }
        return offset;
    }
};

pub const ClassKind = union(enum) {
    record: RecordInfo,
    @"enum": EnumInfo,
};

pub const ClassInfo = struct {
    id: ClassId,
    name: []const u8,
    kind: ClassKind,

    pub fn deinit(self: *@This(), alloc: std.mem.Allocator) void {
        alloc.free(self.name);
        switch (self.kind) {
            .record => |*record| record.deinit(alloc),
            .@"enum" => |*@"enum"| @"enum".deinit(alloc),
        }
    }
};
