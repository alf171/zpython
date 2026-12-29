const std = @import("std");
const ArrayList = std.ArrayList;
const IrBuilder = @import("ir_builder.zig").IrBuilder;
const ClassInfo = @import("common").class.ClassInfo;
const ClassId = @import("common").class.ClassId;
const ComptimeParam = @import("common").function.ComptimeParam;
const TypeInfo = @import("common").types.TypeInfo;
const TypeId = @import("common").types.TypeId;
const TypeVarId = @import("common").types.TypeVarId;
const TypeStore = @import("common").types.TypeStore;
const Param = @import("common").function.Param;
const ParsedConstant = @import("common").function.ParsedConstant;
const Function = @import("common").function.Function;
const Decorators = @import("common").function.Decorators;
const FunctionKind = @import("common").function.FunctionKind;
const ConstValue = @import("common").ir.ConstValue;
const ValueRef = @import("common").ir.ValueRef;
const diagnostics = @import("diagnostics.zig");
const parseConstant = @import("sema.zig").parseConstant;

pub const c = @cImport({
    @cInclude("Python.h");
});
pub const PyObject = c.PyObject;

pub const SubscriberTypes = union(enum) {
    array,
    tuple,
    callable,
    instance: ClassId,
    lds_ptr,
    meta_type,
};

pub const StmtKind = enum {
    Assign,
    AnnotatedAssign,
    Expr,
    If,
    While,
    For,
    FuncDef,
    Return,
    Pass,
    Import,
    ImportFrom,
    AugAssign,
    ClassDef,
    Continue,
    Break,
    Unknown,
};

pub fn getPyType(stmt: *PyObject) []const u8 {
    const _type = c.PyObject_Type(stmt);
    const name_ptr = c.PyObject_GetAttrString(_type, "__name__");
    return std.mem.span(c.PyUnicode_AsUTF8(name_ptr));
}

pub fn getStmtKind(stmt: *PyObject) StmtKind {
    const name = getPyType(stmt);

    if (std.mem.eql(u8, name, "Assign")) return .Assign;
    if (std.mem.eql(u8, name, "Expr")) return .Expr;
    if (std.mem.eql(u8, name, "If")) return .If;
    if (std.mem.eql(u8, name, "While")) return .While;
    if (std.mem.eql(u8, name, "For")) return .For;
    if (std.mem.eql(u8, name, "AnnAssign")) return .AnnotatedAssign;
    if (std.mem.eql(u8, name, "FunctionDef")) return .FuncDef;
    if (std.mem.eql(u8, name, "Return")) return .Return;
    if (std.mem.eql(u8, name, "Pass")) return .Pass;
    if (std.mem.eql(u8, name, "Import")) return .Import;
    if (std.mem.eql(u8, name, "ImportFrom")) return .ImportFrom;
    if (std.mem.eql(u8, name, "AugAssign")) return .AugAssign;
    if (std.mem.eql(u8, name, "ClassDef")) return .ClassDef;
    if (std.mem.eql(u8, name, "Continue")) return .Continue;
    if (std.mem.eql(u8, name, "Break")) return .Break;
    return .Unknown;
}

pub fn printAstDump(node: *PyObject) void {
    const ast_module = c.PyImport_ImportModule("ast");
    std.debug.assert(ast_module != null);

    const dump_fn = c.PyObject_GetAttrString(ast_module, "dump");
    std.debug.assert(dump_fn != null);

    const dumped_obj = c.PyObject_CallFunction(dump_fn, "O", node);
    std.debug.assert(dumped_obj != null);

    const dumped = c.PyUnicode_AsUTF8(dumped_obj);
    std.debug.assert(dumped != null);

    std.debug.print("{s}\n", .{dumped});
}

pub fn declareClassesInAst(ast: *PyObject, ir_builder: *IrBuilder, alloc: std.mem.Allocator) !void {
    const body = c.PyObject_GetAttrString(ast, "body");
    std.debug.assert(body != null);

    for (0..@intCast(c.PyList_Size(body))) |i| {
        const stmt = c.PyList_GetItem(body, @intCast(i));
        std.debug.assert(stmt != null);
        switch (getStmtKind(stmt)) {
            .ClassDef => try declareClass(stmt, ir_builder, alloc),
            else => {},
        }
    }
}

/// walk `__init__` so that cycle resolution can read fields
pub fn walkClassInitializerInAst(ast: *PyObject, ir_builder: *IrBuilder, alloc: std.mem.Allocator) !void {
    const body = c.PyObject_GetAttrString(ast, "body");
    std.debug.assert(body != null);

    for (0..@intCast(c.PyList_Size(body))) |i| {
        const stmt = c.PyList_GetItem(body, @intCast(i));
        std.debug.assert(stmt != null);
        if (getStmtKind(stmt) != .ClassDef) continue;
        const name_obj = c.PyObject_GetAttrString(stmt, "name");
        std.debug.assert(name_obj != null);
        const name = std.mem.span(c.PyUnicode_AsUTF8(name_obj));

        const class = ir_builder.findClass(name) orelse {
            return error.ClassNotDeclared;
        };

        const class_body = c.PyObject_GetAttrString(stmt, "body");
        std.debug.assert(class_body != null);
        for (0..@intCast(c.PyList_Size(class_body))) |j| {
            const member = c.PyList_GetItem(class_body, @intCast(j));
            std.debug.assert(member != null);
            if (getStmtKind(member) != .FuncDef) continue;

            const method_name_raw = c.PyObject_GetAttrString(member, "name");
            std.debug.assert(method_name_raw != null);
            const method_name = std.mem.span(c.PyUnicode_AsUTF8(method_name_raw));
            if (!std.mem.eql(u8, method_name, "__init__")) continue;

            // set and restore current class
            const saved_class = ir_builder.current_class;
            ir_builder.current_class = class.id;
            defer ir_builder.current_class = saved_class;
            // type params
            const saved_type_params = ir_builder.active_param_types;
            ir_builder.active_param_types = class.kind.record.comptime_params;
            defer ir_builder.active_param_types = saved_type_params;

            const init_body = c.PyObject_GetAttrString(member, "body");
            std.debug.assert(init_body != null);

            for (0..@intCast(c.PyList_Size(init_body))) |k| {
                const init_stmt = c.PyList_GetItem(init_body, @intCast(k));
                std.debug.assert(init_stmt != null);

                // only support annotated assignment for now.
                // type inference is done in walk so it's just easier
                // to handle things being explicit.
                if (getStmtKind(init_stmt) != .AnnotatedAssign) continue;
                // AnnAssign(target=Attribute(value=Name(id='self', ctx=Load()), attr='data', ctx=Store()), annotation=Subscript(value=Name(id='list', ctx=Load()), slice=Name(id='T', ctx=Load()), ctx=Load()), value=Name(id='data', ctx=Load()), simple=0)
                const target = c.PyObject_GetAttrString(init_stmt, "target");
                std.debug.assert(target != null);
                // only parse attributes
                if (!std.mem.eql(u8, getPyType(target), "Attribute")) continue;
                const receiver = c.PyObject_GetAttrString(target, "value");
                std.debug.assert(receiver != null);
                // require self.<field>
                if (!std.mem.eql(u8, getPyType(receiver), "Name")) continue;
                const id = c.PyObject_GetAttrString(receiver, "id");
                std.debug.assert(id != null);
                const receiver_name = std.mem.span(c.PyUnicode_AsUTF8(id));
                if (!std.mem.eql(u8, receiver_name, "self")) continue;

                const attr = c.PyObject_GetAttrString(target, "attr");
                std.debug.assert(attr != null);
                const field_name = std.mem.span(c.PyUnicode_AsUTF8(attr));
                // walk each field once
                if (class.kind.record.findField(field_name) != null) continue;
                const annotation = c.PyObject_GetAttrString(init_stmt, "annotation");
                if (annotation == null) {
                    return error.DuplicateFields;
                }

                const field_type = try parseTypeAnnotation(annotation, ir_builder, alloc);
                defer field_type.deinit(alloc);
                const owned_name = try alloc.dupe(u8, field_name);
                errdefer alloc.free(owned_name);

                try class.kind.record.fields.append(alloc, .{
                    .name = owned_name,
                    .type = try ir_builder.program.type_store.intern(field_type, alloc),
                });
            }
        }
    }
}

pub fn declareFunctionsInAst(ast: *PyObject, ir_builder: *IrBuilder, alloc: std.mem.Allocator) !void {
    const body = c.PyObject_GetAttrString(ast, "body");
    std.debug.assert(body != null);

    for (0..@intCast(c.PyList_Size(body))) |i| {
        const stmt = c.PyList_GetItem(body, @intCast(i));
        std.debug.assert(stmt != null);
        switch (getStmtKind(stmt)) {
            .FuncDef => try declareFuncDef(stmt, ir_builder, null, alloc),
            .ClassDef => {
                const name_obj = c.PyObject_GetAttrString(stmt, "name");
                std.debug.assert(name_obj != null);
                const name = std.mem.span(c.PyUnicode_AsUTF8(name_obj));

                const class_id = (ir_builder.findClass(name) orelse {
                    return error.ClassNotDeclared;
                }).id;

                const class_body = c.PyObject_GetAttrString(stmt, "body");
                std.debug.assert(class_body != null);
                for (0..@intCast(c.PyList_Size(class_body))) |j| {
                    const method = c.PyList_GetItem(class_body, @intCast(j));
                    std.debug.assert(method != null);
                    if (getStmtKind(method) == .FuncDef) {
                        try declareFuncDef(method, ir_builder, class_id, alloc);
                    }
                }
            },
            else => {},
        }
    }
}

pub const ClassDecorators = struct {
    @"struct": bool = false,
};

fn declareClass(stmt: *PyObject, ir_builder: *IrBuilder, alloc: std.mem.Allocator) !void {
    const decorators = try parseDecorators(ClassDecorators, stmt);
    const name_obj = c.PyObject_GetAttrString(stmt, "name");
    std.debug.assert(name_obj != null);
    const raw_name = c.PyUnicode_AsUTF8(name_obj);
    std.debug.assert(raw_name != null);
    const name = std.mem.span(raw_name);

    const id: ClassId = ir_builder.nextClassIdx();
    const class_type_params = try parseComptimeParams(stmt, ir_builder, alloc);

    const bases_obj = c.PyObject_GetAttrString(stmt, "bases");
    std.debug.assert(bases_obj != null);
    const base_count = c.PyList_Size(bases_obj);
    if (base_count > 1) return error.MultipleInheritanceNotSupported;
    var is_enum = false;
    const base_class_id: ?ClassId = if (base_count == 0)
        null
    else blk: {
        const base_obj = c.PyList_GetItem(bases_obj, 0);
        std.debug.assert(base_obj != null);
        // TODO: support generics here too
        const id_obj = c.PyObject_GetAttrString(base_obj, "id");
        std.debug.assert(id_obj != null);
        const base_raw_name = c.PyUnicode_AsUTF8(id_obj);
        std.debug.assert(base_raw_name != null);
        const base_name = std.mem.span(base_raw_name);
        if (std.mem.eql(u8, "Enum", base_name)) {
            is_enum = true;
            break :blk null;
        }
        const base_class = ir_builder.findClass(base_name) orelse {
            std.debug.print("cant find base class {s}\n", .{base_name});
            return error.InvalidBaseClass;
        };
        break :blk base_class.id;
    };
    const class_info: ClassInfo = .{
        .id = id,
        .name = try alloc.dupe(u8, name),
        .kind = if (is_enum)
            .{ .@"enum" = .{ .members = .empty } }
        else
            .{ .record = .init(class_type_params, base_class_id, .{
                .is_struct = decorators.@"struct",
            }) },
    };
    try ir_builder.program.classes.append(
        alloc,
        class_info,
    );
}

fn declareFuncDef(stmt: *PyObject, ir_builder: *IrBuilder, class_id: ?ClassId, alloc: std.mem.Allocator) !void {
    // set and restore current class
    const saved_class = ir_builder.current_class;
    ir_builder.current_class = class_id;
    defer ir_builder.current_class = saved_class;
    // start walking function
    const func_name_obj = c.PyObject_GetAttrString(stmt, "name");
    std.debug.assert(func_name_obj != null);
    const raw_func_name = c.PyUnicode_AsUTF8(func_name_obj);
    std.debug.assert(raw_func_name != null);
    const func_name = std.mem.span(raw_func_name);
    const args_obj = c.PyObject_GetAttrString(stmt, "args");
    std.debug.assert(args_obj != null);
    const args_list = c.PyObject_GetAttrString(args_obj, "args");
    std.debug.assert(args_list != null);
    // std.debug.print(
    //     "walk function {s} from module {s}\n",
    //     .{ func_name, irBuilder.current_module_name },
    // );

    const decorators = try parseDecorators(Decorators, stmt);
    // type params (generics)
    var type_params: ArrayList(ComptimeParam) = .empty;
    errdefer {
        for (type_params.items) |*t_param| {
            t_param.deinit(alloc);
        }
        type_params.deinit(alloc);
    }
    if (class_id) |id| {
        if (!decorators.staticmethod) {
            const class = ir_builder.getClass(id);

            for (class.kind.record.comptime_params) |*comptime_param| {
                try type_params.append(alloc, try comptime_param.clone(alloc));
            }
        }
    }

    const function_type_params = try parseComptimeParams(stmt, ir_builder, alloc);
    defer alloc.free(function_type_params);
    try type_params.appendSlice(alloc, function_type_params);

    const saved_type_params = ir_builder.active_param_types;
    ir_builder.active_param_types = type_params.items;
    defer ir_builder.active_param_types = saved_type_params;

    // function params
    var params: ArrayList(Param) = .empty;
    errdefer {
        for (params.items) |*param| {
            param.deinit(alloc);
        }
        params.deinit(alloc);
    }
    // iterate through args
    for (0..@intCast(c.PyList_Size(args_list))) |i| {
        const arg_obj = c.PyList_GetItem(args_list, @intCast(i));
        std.debug.assert(arg_obj != null);

        const arg_obj_name = c.PyObject_GetAttrString(arg_obj, "arg");
        std.debug.assert(arg_obj_name != null);
        const annotation = c.PyObject_GetAttrString(arg_obj, "annotation");
        std.debug.assert(annotation != null);

        // only param 0 for classes becomes instance
        const arg_type: TypeInfo = if (class_id == null or decorators.staticmethod or i != 0)
            try parseTypeAnnotation(annotation, ir_builder, alloc)
        else instance: {
            const class = ir_builder.getClass(class_id.?);
            const instance_args = try alloc.alloc(ConstValue, class.kind.record.comptime_params.len);

            for (class.kind.record.comptime_params, 0..) |comptime_param, type_i| {
                instance_args[type_i] = .{ .type = try ir_builder.program.type_store.intern(.{ .type_variable = .{
                    .id = comptime_param.id,
                    .name = comptime_param.name,
                } }, alloc) };
            }
            break :instance .{ .instance = .{
                .class_id = class_id.?,
                .args = instance_args,
            } };
        };
        defer arg_type.deinit(alloc);
        const raw_name = c.PyUnicode_AsUTF8(arg_obj_name);
        std.debug.assert(raw_name != null);
        const name = std.mem.span(raw_name);

        try params.append(alloc, .{
            .name = try alloc.dupe(u8, name),
            .type = try ir_builder.program.type_store.intern(arg_type, alloc),
        });
    }
    // default function params
    const default_objs = c.PyObject_GetAttrString(args_obj, "defaults");
    std.debug.assert(default_objs != null);
    const default_len: usize = @intCast(c.PyList_Size(default_objs));
    for (0..default_len) |i| {
        const default_obj = c.PyList_GetItem(default_objs, @intCast(i));
        std.debug.assert(default_obj != null);
        const value_obj = c.PyObject_GetAttrString(default_obj, "value");
        std.debug.assert(value_obj != null);

        const param_index = params.items.len - default_len + i;
        const param = &params.items[param_index];
        const param_type = ir_builder.program.type_store.get(param.type);
        params.items[param_index].default = try parseConstant(value_obj, param_type, &ir_builder.program.type_store, alloc);
    }

    // walk annotation to get function kind
    const kind: FunctionKind = if (decorators.gpu != null)
        .gpu_kernel
    else
        .host;
    // return type
    const returns = c.PyObject_GetAttrString(stmt, "returns");
    const return_type = try parseTypeAnnotation(returns, ir_builder, alloc);
    defer return_type.deinit(alloc);

    // append class name onto its methods
    const definition_name = if (class_id) |id| blk: {
        const class = ir_builder.getClass(id);
        const name = try std.fmt.allocPrint(alloc, "{s}__{s}", .{ class.name, func_name });
        break :blk name;
    } else func_name;
    defer if (class_id != null) alloc.free(definition_name);

    try ir_builder.program.functions.append(alloc, try Function.init(
        definition_name,
        ir_builder.nextFunctionId(),
        ir_builder.current_module_id,
        ir_builder.current_module_name,
        try params.toOwnedSlice(alloc),
        try type_params.toOwnedSlice(alloc),
        try ir_builder.program.type_store.intern(return_type, alloc),
        ir_builder.function_origin,
        kind,
        decorators.@"inline",
        if (decorators.gpu) |gpu| gpu.sync else true,
        alloc,
    ));
    if (class_id) |id| {
        const function = &ir_builder.program.functions.items[ir_builder.program.functions.items.len - 1];
        try ir_builder.getClassRecord(id).methods.append(alloc, .{
            .name = try alloc.dupe(u8, func_name),
            .function_id = function.id,
            .function_label = try alloc.dupe(u8, function.label),
            .is_static = decorators.staticmethod,
        });
    }
}

pub fn parseTypeAnnotation(
    annotation: *PyObject,
    ir_builder: *IrBuilder,
    alloc: std.mem.Allocator,
) anyerror!TypeInfo {
    const kind = getPyType(annotation);
    // Name(id='int', ctx=Load())
    if (std.mem.eql(u8, kind, "Name")) {
        const annotation_id_obj = c.PyObject_GetAttrString(annotation, "id");
        std.debug.assert(annotation_id_obj != null);
        const annotation_id = c.PyUnicode_AsUTF8(annotation_id_obj);
        std.debug.assert(annotation_id != null);

        const annotation_name = std.mem.span(annotation_id);
        if (std.mem.eql(u8, annotation_name, "int")) return .i64;
        if (std.mem.eql(u8, annotation_name, "i32")) return .i32;
        if (std.mem.eql(u8, annotation_name, "bool")) return .bool;
        if (std.mem.eql(u8, annotation_name, "float")) return .f64;
        if (std.mem.eql(u8, annotation_name, "f32")) return .f32;
        if (std.mem.eql(u8, annotation_name, "f16")) return .f16;
        if (std.mem.eql(u8, annotation_name, "bf16")) return .bf16;
        if (std.mem.eql(u8, annotation_name, "char")) return .char;
        if (ir_builder.getActiveParmType(annotation_name)) |param_type| {
            return .{ .type_variable = .{
                .id = param_type.id,
                .name = param_type.name,
            } };
        }
        if (ir_builder.findClass(annotation_name)) |class| {
            switch (class.kind) {
                .record => |record| {
                    // generics with erasure
                    if (record.comptime_params.len != 0) {
                        return .{ .instance = .{ .class_id = class.id, .args = null } };
                    }
                },
                .@"enum" => return .{ .@"enum" = class.id },
            }
            return .{ .instance = .{
                .class_id = class.id,
                .args = try alloc.alloc(ConstValue, 0),
            } };
        }
        if (ir_builder.currentFunction().findComptimeParam(annotation_name)) |type_param| {
            return .{ .type_variable = .{
                .id = type_param.id,
                .name = type_param.name,
            } };
        }
        diagnostics.report(annotation, ir_builder.current_file, "invalid type '{s}'", .{annotation_id});
        return error.DiagnosticReported;
    } else if (std.mem.eql(u8, kind, "Subscript")) {
        const slice_obj = c.PyObject_GetAttrString(annotation, "slice");
        std.debug.assert(slice_obj != null);

        switch (try getSubscriberType(annotation, ir_builder)) {
            // Subscript(value=Name(id='array', ctx=Load()), slice=Name(id='int', ctx=Load()), ctx=Load())
            .array => {
                // comptime array
                if (std.mem.eql(u8, getPyType(slice_obj), "Tuple")) {
                    const args = try parseComptimeArgs(slice_obj, ir_builder, alloc);
                    defer alloc.free(args);
                    if (args.len != 2) return error.InvalidComptimeArgs;
                    return .{ .fixed_array = .{
                        .element = args[0].type,
                        .length = args[1],
                    } };
                }
                // runtime array
                const elem_type = try parseTypeAnnotation(slice_obj, ir_builder, alloc);
                const elem_id = try ir_builder.program.type_store.intern(elem_type, alloc);
                return .{ .array = elem_id };
            },
            // Subscript(value=Name(id='tuple', ctx=Load()), slice=Tuple(elts=[Name(id='int', ctx=Load()), Name(id='int', ctx=Load())], ctx=Load()), ctx=Load())
            .tuple => {
                const elts = c.PyObject_GetAttrString(slice_obj, "elts");
                std.debug.assert(elts != null);
                const len: usize = @intCast(c.PyList_Size(elts));
                const elem_types = try alloc.alloc(TypeVarId, len);
                for (0..len) |i| {
                    const elt = c.PyList_GetItem(elts, @intCast(i));
                    std.debug.assert(elt != null);
                    const elem_type = try parseTypeAnnotation(elt, ir_builder, alloc);
                    defer elem_type.deinit(alloc);
                    elem_types[i] = try ir_builder.program.type_store.intern(elem_type, alloc);
                }
                return .{ .tuple = elem_types };
            },
            // Subscript(value=Name(id='Callable', ctx=Load()), slice=Tuple(elts=[List(elts=[Name(id='bool', ctx=Load())], ctx=Load()), Name(id='int', ctx=Load())], ctx=Load()), ctx=Load())
            .callable => {
                const elts = c.PyObject_GetAttrString(slice_obj, "elts");
                std.debug.assert(elts != null);
                const len: usize = @intCast(c.PyList_Size(elts));
                std.debug.assert(len == 2);
                const params_obj = c.PyList_GetItem(elts, 0);
                std.debug.assert(params_obj != null);
                const return_obj = c.PyList_GetItem(elts, 1);
                std.debug.assert(return_obj != null);

                const params_elts = c.PyObject_GetAttrString(params_obj, "elts");
                std.debug.assert(params_elts != null);
                const input_len: usize = @intCast(c.PyList_Size(params_elts));
                const elem_types = try alloc.alloc(TypeVarId, input_len);
                errdefer alloc.free(elem_types);
                for (0..input_len) |i| {
                    const elt = c.PyList_GetItem(params_elts, @intCast(i));
                    std.debug.assert(elt != null);
                    const elem_type = try parseTypeAnnotation(elt, ir_builder, alloc);
                    defer elem_type.deinit(alloc);
                    elem_types[i] = try ir_builder.program.type_store.intern(elem_type, alloc);
                }

                const return_type = try parseTypeAnnotation(return_obj, ir_builder, alloc);
                defer return_type.deinit(alloc);
                return .{ .callable = .{
                    .params = elem_types,
                    .returns = try ir_builder.program.type_store.intern(return_type, alloc),
                } };
            },
            .instance => |class_id| {
                const class = ir_builder.getClass(class_id);
                const arity = class.kind.record.comptime_params.len;

                const elts = if (std.mem.eql(u8, getPyType(slice_obj), "Tuple"))
                    c.PyObject_GetAttrString(slice_obj, "elts")
                else
                    null;
                const count: usize = if (elts) |items| @intCast(c.PyList_Size(items)) else 1;

                if (arity == 0 or count != arity) {
                    diagnostics.report(annotation, ir_builder.current_file, "class '{s}' expects {d} comptime args, got {d}", .{ class.name, arity, count });
                    return error.DiagnosticReported;
                }

                const args = try alloc.alloc(ConstValue, arity);
                errdefer alloc.free(args);

                for (0..@intCast(count)) |i| {
                    const elt = if (elts) |items| c.PyList_GetItem(items, @intCast(i)) else slice_obj;
                    std.debug.assert(elt != null);
                    args[i] = try parseComptimeArg(elt, ir_builder, alloc);
                }

                return .{ .instance = .{
                    .class_id = class_id,
                    .args = args,
                } };
            },
            .lds_ptr => {
                // recursively get type
                const elem_type = try parseTypeAnnotation(slice_obj, ir_builder, alloc);
                const elem_id = try ir_builder.program.type_store.intern(elem_type, alloc);
                return .{ .lds_ptr = elem_id };
            },
            .meta_type => {
                const elem_type = try parseTypeAnnotation(slice_obj, ir_builder, alloc);
                const elem_id = try ir_builder.program.type_store.intern(elem_type, alloc);
                return .{ .meta_type = elem_id };
            },
        }
    } else if (std.mem.eql(u8, kind, "Constant")) {
        const value_obj = c.PyObject_GetAttrString(annotation, "value");
        if (value_obj == c.Py_None()) {
            return .none;
        }
        if (!std.mem.eql(u8, getPyType(value_obj), "str")) {
            return error.ExpectedString;
        }
        // classes support string type lookup
        const raw_class_name = c.PyUnicode_AsUTF8(value_obj);
        const class = ir_builder.findClass(std.mem.span(raw_class_name)) orelse {
            return error.CantFindClass;
        };
        return .{ .instance = .{
            .class_id = class.id,
            .args = try alloc.alloc(ConstValue, 0),
        } };
    } else if (std.mem.eql(u8, kind, "BinOp")) {
        const left_obj = c.PyObject_GetAttrString(annotation, "left");
        std.debug.assert(left_obj != null);
        const right_obj = c.PyObject_GetAttrString(annotation, "right");
        std.debug.assert(right_obj != null);
        var members = try alloc.alloc(TypeVarId, 2);
        errdefer alloc.free(members);
        const left = try parseTypeAnnotation(left_obj, ir_builder, alloc);
        defer left.deinit(alloc);
        const right = try parseTypeAnnotation(right_obj, ir_builder, alloc);
        defer right.deinit(alloc);
        members[0] = try ir_builder.program.type_store.intern(left, alloc);
        members[1] = try ir_builder.program.type_store.intern(right, alloc);
        return .{ .@"union" = .{ .members = members } };
    }
    std.debug.print("kind not supported {s}\n", .{kind});
    return error.NotImpl;
}

pub fn parseComptimeArgs(
    slice: *PyObject,
    ir_builder: *IrBuilder,
    alloc: std.mem.Allocator,
) ![]ConstValue {
    // Tuple(elts=[Name(id='i32', ctx=Load()), Constant(value=6)], ctx=Load())
    if (std.mem.eql(u8, getPyType(slice), "Tuple")) {
        const elements = PyObject.GetAttrString(slice, "elts");
        const count: usize = @intCast(c.PyList_Size(elements));
        const args = try alloc.alloc(ConstValue, count);
        for (0..count) |i| {
            const element = c.PyList_GetItem(elements, @intCast(i));
            args[i] = try parseComptimeArg(element, ir_builder, alloc);
        }
        return args;
    }

    const t = try parseComptimeArg(slice, ir_builder, alloc);
    return alloc.dupe(ConstValue, &.{t});
}

fn parseComptimeArg(
    slice: *PyObject,
    ir_builder: *IrBuilder,
    alloc: std.mem.Allocator,
) !ConstValue {
    if (std.mem.eql(u8, getPyType(slice), "Constant")) {
        const value_obj = PyObject.GetAttrString(slice, "value");
        std.debug.assert(value_obj != null);
        const parsed = try parseConstant(value_obj, null, &ir_builder.program.type_store, alloc);
        return parsed.immediate;
    }

    const t = try parseTypeAnnotation(slice, ir_builder, alloc);
    defer t.deinit(alloc);
    return .{ .type = try ir_builder.program.type_store.intern(t, alloc) };
}

pub fn getSubscriberType(annotation: *PyObject, irBuilder: *IrBuilder) !SubscriberTypes {
    const value_obj = c.PyObject_GetAttrString(annotation, "value");
    std.debug.assert(value_obj != null);
    const id_obj = c.PyObject_GetAttrString(value_obj, "id");
    std.debug.assert(id_obj != null);
    const name = std.mem.span(c.PyUnicode_AsUTF8(id_obj));
    if (std.mem.eql(u8, name, "array")) return .array;
    if (std.mem.eql(u8, name, "tuple")) return .tuple;
    if (std.mem.eql(u8, name, "Callable")) return .callable;
    if (std.mem.eql(u8, name, "lds_ptr")) return .lds_ptr;
    if (std.mem.eql(u8, name, "type")) return .meta_type;
    if (irBuilder.findClass(name)) |class| {
        return .{ .instance = class.id };
    }

    diagnostics.report(annotation, irBuilder.current_file, "unknown type constructor '{s}' in annotation", .{name});
    return error.DiagnosticReported;
}

// ClassDef(name='MiniTorch', type_params=[ TypeVar(name='T'), TypeVar(name='N', bound=Name(id='i32', ctx=Load()))], body=[...])
pub fn parseComptimeParams(stmt: *PyObject, ir_builder: *IrBuilder, alloc: std.mem.Allocator) ![]ComptimeParam {
    const type_params = PyObject.GetAttrString(stmt, "type_params");
    std.debug.assert(type_params != null);

    const type_params_size: usize = @intCast(c.PyList_Size(type_params));
    const result = try alloc.alloc(ComptimeParam, type_params_size);
    for (0..type_params_size) |i| {
        const type_param = c.PyList_GetItem(type_params, @intCast(i));
        std.debug.assert(type_param != null);
        const name_obj = PyObject.GetAttrString(type_param, "name");
        std.debug.assert(name_obj != null);
        const name = PyObject.PyUnicode_AsUTF8(name_obj);
        std.debug.assert(name != null);

        const bound = PyObject.GetAttrString(type_param, "bound");
        std.debug.assert(bound != null);

        const value_type: ?TypeId = if (bound != c.Py_None()) blk: {
            const t = try parseTypeAnnotation(bound, ir_builder, alloc);
            defer t.deinit(alloc);
            break :blk try ir_builder.program.type_store.intern(t, alloc);
        } else null;

        result[i] = .{
            .name = try alloc.dupe(u8, std.mem.span(name)),
            .id = ir_builder.nextTypeVarId(),
            .value_type = value_type,
        };
    }
    return result;
}

// Call(func=Name(id='gpu', ctx=Load()), keywords=[keyword(arg='sync', value=Constant(value=False))])
pub fn parseDecorators(comptime D: type, stmt: *PyObject) !D {
    const decorators = PyObject.GetAttrString(stmt, "decorator_list");
    std.debug.assert(decorators != null);
    var result: D = .{};
    for (0..@intCast(c.PyList_Size(decorators))) |i| {
        const decorator = c.PyList_GetItem(decorators, @intCast(i));
        std.debug.assert(decorator != null);

        const t = getPyType(decorator);
        const is_call = std.mem.eql(u8, t, "Call");
        const name_node = if (is_call) PyObject.GetAttrString(decorator, "func") else decorator;
        std.debug.assert(name_node != null);
        const id_obj = PyObject.GetAttrString(name_node, "id");
        std.debug.assert(id_obj != null);
        const raw_name = c.PyUnicode_AsUTF8(id_obj);
        std.debug.assert(raw_name != null);
        const name = std.mem.span(raw_name);

        var matched = false;
        inline for (std.meta.fields(D)) |field| {
            if (std.mem.eql(u8, name, field.name)) {
                matched = true;
                const slot = &@field(result, field.name);
                switch (field.type) {
                    bool => {
                        if (is_call or slot.*) return error.InvalidDecorator;
                        slot.* = true;
                    },
                    else => {
                        if (slot.* != null) return error.InvalidDecorator;
                        slot.* = blk: {
                            if (!is_call) break :blk .{};
                            const keywords = PyObject.GetAttrString(decorator, "keywords");
                            std.debug.assert(keywords != null);
                            switch (c.PyList_Size(keywords)) {
                                0 => break :blk .{},
                                1 => {},
                                else => return error.InvalidDecorator,
                            }
                            const keyword = c.PyList_GetItem(keywords, @intCast(0));
                            std.debug.assert(keyword != null);
                            const constant = PyObject.GetAttrString(keyword, "value") orelse return error.InvalidDecorator;
                            const value = PyObject.GetAttrString(constant, "value") orelse return error.InvalidDecorator;
                            if (!std.mem.eql(u8, getPyType(value), "bool")) return error.InvalidDecorator;
                            break :blk .{ .sync = c.PyObject_IsTrue(value) == 1 };
                        };
                    },
                }
            }
        }
        if (!matched) return error.InvalidDecorator;
    }
    return result;
}
