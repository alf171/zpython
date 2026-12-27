const std = @import("std");
const ArrayList = std.ArrayList;
const c = @import("python.zig").c;
const StmtKind = @import("python.zig").StmtKind;
const getStmtKind = @import("python.zig").getStmtKind;
const getPyType = @import("python.zig").getPyType;
const printAstDump = @import("python.zig").printAstDump;
const parseComptimeArgs = @import("python.zig").parseComptimeArgs;
const parseDecorators = @import("python.zig").parseDecorators;
const parseTypeAnnotation = @import("python.zig").parseTypeAnnotation;
const parseConstant = @import("sema.zig").parseConstant;
const makeStringLiteral = @import("sema.zig").makeStringLiteral;
const inferReturnType = @import("sema.zig").inferReturnType;
const inferAssingmentType = @import("sema.zig").inferAssignmentType;
const expectedArgumentType = @import("sema.zig").expectedArgumentType;
const resolveCallReturnType = @import("sema.zig").resolveCallReturnType;
const coerceOperand = @import("sema.zig").coerceOperand;
const unifyOrReport = @import("sema.zig").unifyOrReport;
const diagnostics = @import("diagnostics.zig");

const Function = @import("common").function.Function;
const FunctionKind = @import("common").function.FunctionKind;
const ConstValue = @import("common").ir.ConstValue;
const ParsedConstant = @import("common").function.ParsedConstant;
const BasicBlock = @import("common").ir.BasicBlock;
const TypeBindings = @import("common").types.TypeBindings;
const TypeInfo = @import("common").types.TypeInfo;
const TypeId = @import("common").types.TypeId;
const Operand = @import("common").alloc.Operand;
const TypedOperand = @import("common").alloc.TypedOperand;
const ValueRef = @import("common").ir.ValueRef;
const Param = @import("common").function.Param;
const ComptimeParam = @import("common").function.ComptimeParam;
const LocalInfo = @import("common").ir.LocalInfo;
const ClassId = @import("common").class.ClassId;
const ClassInfo = @import("common").class.ClassInfo;
const ClassInstance = @import("common").types.ClassInstance;
const Field = @import("common").class.Field;
const Method = @import("common").class.Method;
const LocalId = @import("common").ir.LocalId;
const Instruction = @import("common").mir.Instruction;
const BinOp = @import("common").ir.BinOp;
const CmpOp = @import("common").ir.CmpOp;
const Program = @import("common").program.Program;
const PhiInput = @import("common").mir.PhiInput;
const UnaryOp = @import("common").ir.UnaryOp;
const Intrinsic = @import("common").mir.Intrinsic;

const IrBuilder = @import("ir_builder.zig").IrBuilder;
const LocalValues = @import("ir_builder.zig").LocalValues;

const LoopBody = @import("loop.zig").LoopBody;
const walkLoop = @import("loop.zig").walkLoop;
const LoopCarry = @import("loop.zig").LoopCarry;

const PyObject = c.PyObject;

const ExprKind = enum { BinOp, UnaryOp, Compare, Constant, Name, Call, List, Tuple, Subscript, IfExp, Attribute, BoolOp, FString, Lambda, Dict, Unknown };

const BuiltinCall = enum { Print, Write, Range, Len, Int, I32, Float, F32, F16, BF16, Char, GlobalIdx, LocalIdx, Max, Exp, Exp2, Log, Cos, Sqrt, Rand, SRand, Type, Hash, ArrayEmpty, WorkgroupAlloc, WorkgroupBarrier, GpuWait, OpenAt, Read, Close, LSeek, Cast, SizeOf, Atoi };

const BoolOp = enum { And, Or };

const RangeBounds = struct {
    start: TypedOperand,
    end: TypedOperand,
};

pub fn walkAstIntoBuilder(obj: ?*c.PyObject, ir_builder: *IrBuilder, alloc: std.mem.Allocator) !void {
    if (obj == null) return;

    const body = c.PyObject_GetAttrString(obj, "body");
    std.debug.assert(body != null);

    _ = try walkStmtList(body, ir_builder, alloc);
}

pub fn walkStmtList(stmts: *PyObject, ir_builder: *IrBuilder, alloc: std.mem.Allocator) anyerror!bool {
    const n = c.PyList_Size(stmts);
    var i: isize = 0;

    while (i < n) : (i += 1) {
        const raw_stmt = c.PyList_GetItem(stmts, i);
        try walkStmt(raw_stmt, ir_builder, alloc);

        const instructions = ir_builder.currentBlock().instructions.items;
        if (instructions.len == 0) continue;
        // stop walking once we've hit a jump or return (its dead code)
        switch (instructions[instructions.len - 1]) {
            .lir => |lir| switch (lir) {
                .function_return, .jump => return true,
                else => {},
            },
            else => {},
        }
    }
    return false;
}

pub fn walkStmt(raw_stmt: *PyObject, ir_builder: *IrBuilder, alloc: std.mem.Allocator) anyerror!void {
    const stmt = getStmtKind(raw_stmt);
    switch (stmt) {
        .Assign => try walkAssignment(raw_stmt, ir_builder, alloc),
        .AnnotatedAssign => try walkAnnotatedAssignment(raw_stmt, ir_builder, alloc),
        .Expr => {
            const value = c.PyObject_GetAttrString(raw_stmt, "value");
            // skip """ comments
            if (getExprKind(value) == .Constant) return;
            _ = try walkExpr(value, ir_builder, null, alloc);
        },
        .If => try walkIf(raw_stmt, ir_builder, alloc),
        .While => try walkWhile(raw_stmt, ir_builder, alloc),
        .For => try walkFor(raw_stmt, ir_builder, alloc),
        .FuncDef => try walkFuncDef(raw_stmt, ir_builder, null, alloc),
        .Return => try walkReturn(raw_stmt, ir_builder, alloc),
        .Pass => {},
        // imports handled in `module.zig`
        .Import, .ImportFrom => {},
        .AugAssign => try walkAugAssignment(raw_stmt, ir_builder, alloc),
        .ClassDef => try walkClassDef(raw_stmt, ir_builder, alloc),
        .Continue => try walkContinue(ir_builder, alloc),
        .Break => try walkBreak(ir_builder, alloc),
        else => {
            std.debug.print("unsupported statement type: {s}: ", .{getPyType(raw_stmt)});
            printAstDump(raw_stmt);
            return error.UnsupportedStatement;
        },
    }
}

fn walkContinue(ir_builder: *IrBuilder, alloc: std.mem.Allocator) !void {
    const context = ir_builder.currentLoop();
    if (context == null) {
        return error.InvalidContinue;
    }
    try ir_builder.emit(.{ .lir = .{ .jump = .{
        .target = context.?.continue_target,
    } } }, alloc);
}

fn walkBreak(ir_builder: *IrBuilder, alloc: std.mem.Allocator) !void {
    const context = ir_builder.currentLoop();
    if (context == null) {
        return error.InvalidBreak;
    }
    try ir_builder.emit(.{ .lir = .{ .jump = .{
        .target = context.?.break_target,
    } } }, alloc);
}

/// class got declared in module
fn walkClassDef(stmt: *PyObject, ir_builder: *IrBuilder, alloc: std.mem.Allocator) !void {
    const name_obj = c.PyObject_GetAttrString(stmt, "name");
    std.debug.assert(name_obj != null);
    const raw_name = c.PyUnicode_AsUTF8(name_obj);
    std.debug.assert(raw_name != null);
    const name = std.mem.span(raw_name);

    const id: ClassId = (ir_builder.findClass(name) orelse return error.ClassNotDeclared).id;

    const bases_obj = c.PyObject_GetAttrString(stmt, "bases");
    std.debug.assert(bases_obj != null);
    const base_count = c.PyList_Size(bases_obj);
    if (base_count > 1) return error.MultipleInheritanceNotSupported;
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
            break :blk null;
        }
        const base_class = ir_builder.findClass(base_name) orelse {
            std.debug.print("cant find base class {s}\n", .{base_name});
            return error.InvalidBaseClass;
        };
        break :blk base_class.id;
    };
    // set base class
    const class = ir_builder.getClass(id);
    switch (class.kind) {
        .record => |*record| record.base_class = base_class_id,
        .@"enum" => {},
    }

    const body_objs = c.PyObject_GetAttrString(stmt, "body");
    std.debug.assert(body_objs != null);
    for (0..@intCast(c.PyList_Size(body_objs))) |i| {
        const body_obj = c.PyList_GetItem(body_objs, @intCast(i));
        std.debug.assert(body_obj != null);
        switch (getStmtKind(body_obj)) {
            .FuncDef => try walkFuncDef(body_obj, ir_builder, id, alloc),
            // """ comment
            .Expr => {},
            .Assign => switch (class.kind) {
                // Assign(targets=[Name(id='RED', ctx=Store())], value=Constant(value=0))
                .@"enum" => |*enum_info| {
                    // lhs
                    const targets = c.PyObject_GetAttrString(body_obj, "targets");
                    std.debug.assert(targets != null);
                    std.debug.assert(c.PyList_Size(targets) == 1);
                    const target = c.PyList_GetItem(targets, 0);
                    std.debug.assert(target != null);
                    const target_name_obj = c.PyObject_GetAttrString(target, "id");
                    std.debug.assert(target_name_obj != null);
                    const raw_target_name = c.PyUnicode_AsUTF8(target_name_obj);
                    const target_name = std.mem.span(raw_target_name);
                    // rhs
                    const value_ast = c.PyObject_GetAttrString(body_obj, "value");
                    std.debug.assert(value_ast != null);
                    const value_obj = c.PyObject_GetAttrString(value_ast, "value");
                    std.debug.assert(value_obj != null);
                    const value_expr = try parseConstant(value_obj, null, &ir_builder.program.type_store, alloc);
                    const value = switch (value_expr) {
                        .immediate => |imm| switch (imm) {
                            .i64 => |int| int,
                            else => return error.InvalidEnumType,
                        },
                        .composite => return error.InvalidEnumType,
                    };
                    try enum_info.members.append(alloc, .{
                        .name = try alloc.dupe(u8, target_name),
                        .value = value,
                    });
                },
                .record => return error.NotImpl,
            },
            else => |e| {
                std.debug.print("cant handle {s}\n", .{@tagName(e)});
                return error.NotImpl;
            },
        }
    }
}

fn walkAugAssignment(stmt: *PyObject, ir_builder: *IrBuilder, alloc: std.mem.Allocator) !void {
    const lhs = c.PyObject_GetAttrString(stmt, "target");
    std.debug.assert(lhs != null);
    const lhs_value = try walkExpr(lhs, ir_builder, null, alloc);

    const rhs = c.PyObject_GetAttrString(stmt, "value");
    const rhs_value = try walkExpr(rhs, ir_builder, null, alloc);

    const result: TypedOperand = .{
        .operand = ir_builder.nextTemp(),
        .type = lhs_value.type,
    };
    try ir_builder.emit(.{ .lir = .{ .binop = .{
        .dst = result,
        .lhs = lhs_value,
        .op = .{ .bop = try getBinOp(stmt) },
        .rhs = rhs_value,
    } } }, alloc);
    try storeAssignmentTarget(lhs, result, ir_builder, alloc);
}

fn walkAssignment(stmt: *PyObject, ir_builder: *IrBuilder, alloc: std.mem.Allocator) !void {
    const targets = c.PyObject_GetAttrString(stmt, "targets");
    std.debug.assert(targets != null);

    const lhs = c.PyList_GetItem(targets, 0);
    std.debug.assert(lhs != null);

    const rhs = c.PyObject_GetAttrString(stmt, "value");
    const expected_type = inferAssingmentType(lhs, ir_builder);
    const rhs_value = try walkExpr(rhs, ir_builder, expected_type, alloc);
    try storeAssignmentTarget(lhs, rhs_value, ir_builder, alloc);
}

fn storeAssignmentTarget(lhs: *PyObject, rhs_value: TypedOperand, ir_builder: *IrBuilder, alloc: std.mem.Allocator) !void {
    const expr = getExprKind(lhs);
    const rhs_type = ir_builder.program.type_store.get(rhs_value.type);
    switch (expr) {
        // Assign(targets=[Name(id='x', ctx=Store())], value=Constant(value=3))
        .Name => {
            const id_obj = c.PyObject_GetAttrString(lhs, "id");
            std.debug.assert(id_obj != null);
            const id = c.PyUnicode_AsUTF8(id_obj);

            const local = try ir_builder.currentScope().getOrCreateLocal(std.mem.span(id), null, &ir_builder.program.type_store, alloc);
            try ir_builder.currentScope().putLocalValues(local, rhs_value);
            try ir_builder.emit(.{ .lir = .{ .store_local = .{
                .local = .{
                    .id = local,
                    .name = try alloc.dupe(u8, std.mem.span(id)),
                    .type = rhs_value.type,
                },
                .src = rhs_value,
            } } }, alloc);
        },
        // Assign(targets=[Subscript(value=Name(id='items', ctx=Load()), slice=Constant(value=3), ctx=Store())], value=Constant(value=0))
        .Subscript => {
            const slice_obj = c.PyObject_GetAttrString(lhs, "slice");
            std.debug.assert(slice_obj != null);
            const value_obj = c.PyObject_GetAttrString(lhs, "value");
            std.debug.assert(value_obj != null);
            const container = try walkExpr(value_obj, ir_builder, null, alloc);
            const container_type = ir_builder.program.type_store.get(container.type);

            switch (container_type) {
                .array, .lds_ptr, .fixed_array => {
                    const slice = try walkExpr(slice_obj, ir_builder, null, alloc);
                    const element_type = container_type.getElementType(ir_builder.program.type_store);
                    if (!element_type.equal(rhs_type)) {
                        const expected = try element_type.toDisplayName(&ir_builder.program, alloc);
                        defer alloc.free(expected);
                        const actual = try rhs_type.toDisplayName(&ir_builder.program, alloc);
                        defer alloc.free(actual);
                        diagnostics.report(lhs, ir_builder.current_file, "cannot assign {s} to element of type {s}", .{ actual, expected });
                        return error.DiagnosticReported;
                    }
                    try ir_builder.emit(.{ .subscript_store = .{
                        .target = container,
                        .index = slice,
                        .src = .{ .top = rhs_value },
                    } }, alloc);
                },
                .instance => |instance| {
                    const class = ir_builder.getClassRecord(instance.class_id);
                    const method = class.findMethod("__setitem__") orelse return error.CantFindSetMethod;
                    const function = ir_builder.getFunction(method.function_id) orelse return error.CantFindFunction;
                    const t = ir_builder.program.type_store.get(function.params[1].type);
                    const hint = if (t.containsGenericVariable(null, ir_builder.program.type_store)) null else t;
                    const slice = try walkExpr(slice_obj, ir_builder, hint, alloc);
                    try ir_builder.emit(.{ .subscript_store = .{
                        .target = container,
                        .index = slice,
                        .src = .{ .top = rhs_value },
                    } }, alloc);
                },
                else => |e| {
                    std.debug.print("cant handle {s}\n", .{@tagName(e)});
                    return error.UnexpectedType;
                },
            }
        },
        // Assign(targets=[Tuple(elts=[Name(id='x', ctx=Store()), Name(id='y', ctx=Store())], ctx=Store())], value=Call(func=Name(id='foobar', ctx=Load()), args=[Constant(value=1), Constant(value=2)]))
        .Tuple => {
            const elts = c.PyObject_GetAttrString(lhs, "elts");
            std.debug.assert(elts != null);
            for (0..@intCast(c.PyList_Size(elts))) |i| {
                const elt = c.PyList_GetItem(elts, @intCast(i));
                std.debug.assert(elt != null);
                if (getExprKind(elt) != .Name) return error.UnsupportedTarget;
                const index: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = try ir_builder.program.type_store.intern(.i64, alloc),
                };
                try ir_builder.emit(.{ .lir = .{ .move = .{
                    .dst = index,
                    .src = .{ .constant = .{ .i64 = @intCast(i) } },
                } } }, alloc);

                const elem_type = switch (rhs_type) {
                    .tuple => |tuple| tuple[i],
                    else => return error.ExpectTuple,
                };
                const elem_dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = elem_type,
                };

                try ir_builder.emit(.{ .subscript = .{
                    .dst = elem_dst,
                    .src = rhs_value,
                    .index = index,
                } }, alloc);

                const id_obj = c.PyObject_GetAttrString(elt, "id");
                std.debug.assert(id_obj != null);
                const id = c.PyUnicode_AsUTF8(id_obj);

                const local = try ir_builder.currentScope().getOrCreateLocal(std.mem.span(id), null, &ir_builder.program.type_store, alloc);

                try ir_builder.currentScope().putLocalValues(local, elem_dst);
                try ir_builder.emit(.{ .lir = .{ .store_local = .{
                    .local = .{
                        .id = local,
                        .name = try alloc.dupe(u8, std.mem.span(id)),
                        .type = elem_type,
                    },
                    .src = elem_dst,
                } } }, alloc);
            }
        },
        // Attribute(value=Name(id='self', ctx=Load()), attr='name', ctx=Store())
        .Attribute => {
            const instance_obj = c.PyObject_GetAttrString(lhs, "value");
            std.debug.assert(instance_obj != null);
            const attribute_obj = c.PyObject_GetAttrString(lhs, "attr");
            std.debug.assert(attribute_obj != null);

            const raw_field_name = c.PyUnicode_AsUTF8(attribute_obj);
            const field_name: []const u8 = std.mem.span(raw_field_name);
            std.debug.assert(raw_field_name != null);

            const instance_expr = try walkExpr(instance_obj, ir_builder, null, alloc);
            const instance_type = ir_builder.program.type_store.get(instance_expr.type);
            const instance = switch (instance_type) {
                .instance => |id| id,
                else => return error.ExpectedInstance,
            };
            const class = ir_builder.getClassRecord(instance.class_id);
            const field_idx = class.findFieldIdx(std.mem.span(raw_field_name));
            var field: ?*Field = null;

            // first time self so define field
            if (field_idx == null) {
                try class.fields.append(alloc, .{
                    .name = try alloc.dupe(u8, field_name),
                    .type = rhs_value.type,
                });
                field = &class.fields.items[class.fields.items.len - 1];
            } else {
                // reassignemnt scenario
                field = &class.fields.items[field_idx.?];
                var bindings: TypeBindings = .init(alloc);
                defer bindings.deinit(alloc);
                try ir_builder.program.type_store.unify(field.?.type, rhs_value.type, &bindings, alloc);
            }

            try ir_builder.emit(.{ .field_store = .{
                .instance = instance_expr,
                .field_index = field_idx orelse (class.fields.items.len - 1),
                .src = rhs_value,
            } }, alloc);
        },
        else => |e| {
            std.debug.print("cant handle {s}\n", .{@tagName(e)});
            return error.NotImpl;
        },
    }
}

// 1. AnnAssign(target=Name(id='a', ctx=Store()), annotation=..., value=Constant(value=5), simple=1)
// 2. AnnAssign(target=Name(id='a', ctx=Store()), annotation=..., value=List(elts=[Constant(value=1), Constant(value=2), Constant(value=3)], ctx=Load()), simple=1)
fn walkAnnotatedAssignment(stmt: *PyObject, ir_builder: *IrBuilder, alloc: std.mem.Allocator) !void {
    const target = c.PyObject_GetAttrString(stmt, "target");
    std.debug.assert(target != null);

    const annotation = c.PyObject_GetAttrString(stmt, "annotation");
    const annotation_type = try parseTypeAnnotation(annotation, ir_builder, alloc);
    defer annotation_type.deinit(alloc);
    const rhs = c.PyObject_GetAttrString(stmt, "value");
    const rhs_value = try walkExpr(rhs, ir_builder, annotation_type, alloc);

    switch (getExprKind(target)) {
        .Name => {
            const target_id_obj = c.PyObject_GetAttrString(target, "id");
            std.debug.assert(target_id_obj != null);
            const target_id = c.PyUnicode_AsUTF8(target_id_obj);
            const local = try ir_builder.currentScope().getOrCreateLocal(
                std.mem.span(target_id),
                annotation_type,
                &ir_builder.program.type_store,
                alloc,
            );
            try ir_builder.currentScope().putLocalValues(local, rhs_value);
            try ir_builder.emit(.{ .lir = .{ .store_local = .{
                .local = .{
                    .id = local,
                    .name = try alloc.dupe(u8, std.mem.span(target_id)),
                    .type = try ir_builder.program.type_store.intern(annotation_type, alloc),
                },
                .src = rhs_value,
            } } }, alloc);
        },
        .Attribute => try storeAssignmentTarget(target, rhs_value, ir_builder, alloc),
        else => return error.UnsupportedTarget,
    }
}

pub fn walkExpr(stmt: *PyObject, ir_builder: *IrBuilder, expected_type: ?TypeInfo, alloc: std.mem.Allocator) !TypedOperand {
    const value = try walkExprInner(stmt, ir_builder, expected_type, alloc);
    return try coerceOperand(value, expected_type, ir_builder, alloc);
}

pub fn walkExprInner(stmt: *PyObject, ir_builder: *IrBuilder, expected_type: ?TypeInfo, alloc: std.mem.Allocator) anyerror!TypedOperand {
    switch (getExprKind(stmt)) {
        .BinOp => {
            const left = c.PyObject_GetAttrString(stmt, "left");
            const right = c.PyObject_GetAttrString(stmt, "right");

            const op = try getBinOp(stmt);
            // list repeat has expected_type propogate through only lhs
            const lhs_expected_type: ?TypeInfo = if (expected_type) |t|
                switch (t) {
                    .array, .instance => t,
                    else => null,
                }
            else
                null;
            // order here will impact temp numbering
            const lhs = try walkExpr(left, ir_builder, lhs_expected_type, alloc);
            const rhs = try walkExpr(right, ir_builder, null, alloc);

            const lhs_type = ir_builder.program.type_store.get(lhs.type);
            const result_type: TypeId = switch (lhs_type) {
                .instance => |instance| blk: {
                    const class = ir_builder.getClass(instance.class_id);
                    const func = op.toClassBuiltin();
                    const method = class.kind.record.findMethod(func) orelse {
                        std.debug.print("cant find method `{s}` on class `{s}`\n", .{ func, class.name });
                        return error.CantFindMethod;
                    };
                    const function = ir_builder.getFunction(method.function_id) orelse {
                        return error.CantFindFunction;
                    };
                    break :blk try inferReturnType(&ir_builder.program, function, &.{ lhs, rhs }, alloc);
                },
                else => blk: {
                    if (expected_type) |t| break :blk try ir_builder.program.type_store.intern(t, alloc);
                    break :blk lhs.type;
                },
            };

            const dst: TypedOperand = .{
                .operand = ir_builder.nextTemp(),
                .type = result_type,
            };
            try ir_builder.emit(.{ .lir = .{ .binop = .{
                .dst = dst,
                .op = .{ .bop = op },
                .lhs = lhs,
                .rhs = rhs,
            } } }, alloc);
            return dst;
        },
        .UnaryOp => {
            const operand_obj = c.PyObject_GetAttrString(stmt, "operand");
            const src = try walkExpr(operand_obj, ir_builder, expected_type, alloc);
            const dst: TypedOperand = .{
                .operand = ir_builder.nextTemp(),
                .type = src.type,
            };
            const op = try getUnaryOp(stmt);
            try ir_builder.emit(.{ .lir = .{ .unaryop = .{
                .dst = dst,
                .op = op,
                .src = src,
            } } }, alloc);
            return dst;
        },
        .Constant => {
            const value_obj = c.PyObject_GetAttrString(stmt, "value");
            std.debug.assert(value_obj != null);
            // <variable> = None
            if (value_obj == c.Py_None()) {
                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = try ir_builder.program.type_store.intern(.none, alloc),
                };
                try ir_builder.emit(.{ .lir = .{ .move = .{
                    .dst = dst,
                    .src = .{ .constant = .none },
                } } }, alloc);

                return dst;
            }
            const parsed_constant = try parseConstant(value_obj, expected_type, &ir_builder.program.type_store, alloc);
            switch (parsed_constant) {
                .immediate => |imm| {
                    const constant_type = if (expected_type) |t|
                        try ir_builder.program.type_store.intern(t, alloc)
                    else
                        try ir_builder.program.type_store.intern(imm.toType(), alloc);
                    const dst: TypedOperand = .{
                        .operand = ir_builder.nextTemp(),
                        .type = constant_type,
                    };
                    try ir_builder.emit(.{ .lir = .{ .move = .{
                        .dst = dst,
                        .src = .{ .constant = imm },
                    } } }, alloc);
                    return dst;
                },
                .composite => |comp| {
                    const dst: TypedOperand = .{
                        .operand = ir_builder.nextTemp(),
                        .type = comp.type,
                    };
                    try ir_builder.emit(.{ .array_literal = .{
                        .dst = dst,
                        .elements = comp.elements,
                    } }, alloc);
                    return try wrapString(dst, ir_builder, alloc);
                },
            }
        },
        // List(elts=[Constant(value=1), Constant(value=2), Constant(value=3)], ctx=Load())
        .List => {
            const elements = c.PyObject_GetAttrString(stmt, "elts");
            std.debug.assert(elements != null);
            const expected_elem_type: ?TypeInfo = if (expected_type) |t|
                switch (t) {
                    .instance => |instance| blk: {
                        const class = ir_builder.getClassRecord(instance.class_id);
                        const method = class.findMethod("__getitem__") orelse {
                            return error.CantFindGetItem;
                        };
                        const function = ir_builder.getFunction(method.function_id) orelse {
                            return error.CantFindFunction;
                        };
                        var bindings: TypeBindings = .init(alloc);
                        defer bindings.deinit(alloc);

                        const tid = try ir_builder.program.type_store.intern(t, alloc);
                        try ir_builder.program.type_store.unify(function.params[0].type, tid, &bindings, alloc);
                        const sid = try ir_builder.program.type_store.substitute(function.return_type, &bindings, alloc);
                        break :blk try ir_builder.program.type_store.get(sid).clone(alloc);
                    },
                    else => try t.getElementType(ir_builder.program.type_store).clone(alloc),
                }
            else
                null;
            defer if (expected_elem_type) |t| t.deinit(alloc);

            const fixed = expected_type != null and expected_type.? == .fixed_array;
            const array = try walkArray(elements, ir_builder, expected_elem_type, fixed, alloc);
            // early return if we should return an array
            if (fixed or (expected_type != null and expected_type.? == .array)) {
                return array;
            }
            // otherwise wrap in a list
            const class = ir_builder.findClass("list") orelse return error.ClassNotLoaded;
            const class_record = &class.kind.record;
            const init_method = class_record.findMethod("__init__") orelse return error.CantFindFromArray;
            const init_fn = ir_builder.getFunction(init_method.function_id) orelse return error.CantFindFunction;
            var bindings: TypeBindings = .init(alloc);
            defer bindings.deinit(alloc);

            try ir_builder.program.type_store.unify(init_fn.params[1].type, array.type, &bindings, alloc);
            const dst_args = try alloc.alloc(ConstValue, class_record.comptime_params.len);
            defer alloc.free(dst_args);
            for (class_record.comptime_params, 0..) |type_param, i| {
                const t = bindings.get(type_param.id) orelse return error.CantResolveType;
                dst_args[i] = .{ .type = t.type };
            }
            const dst: TypedOperand = .{
                .operand = ir_builder.nextTemp(),
                .type = try ir_builder.program.type_store.intern(.{ .instance = .{
                    .class_id = class.id,
                    .args = dst_args,
                } }, alloc),
            };
            const args = try alloc.alloc(TypedOperand, 1);
            args[0] = array;
            try ir_builder.emit(.{ .class_init = .{
                .dst = dst,
                .class_id = class.id,
                .args = args,
            } }, alloc);
            return dst;
        },
        // Tuple(elts=[Name(id='x', ctx=Load()), Name(id='y', ctx=Load())], ctx=Load())
        .Tuple => {
            const elts_obj = c.PyObject_GetAttrString(stmt, "elts");
            std.debug.assert(elts_obj != null);
            const len: usize = @intCast(c.PyList_Size(elts_obj));
            const expected_element_ids: ?[]const TypeId = if (expected_type) |t|
                switch (t) {
                    .tuple => |tup| blk: {
                        if (tup.len != len) return error.MismatchingTypes;
                        break :blk tup;
                    },
                    else => null,
                }
            else
                null;
            var elements = try alloc.alloc(ValueRef, len);
            var element_type_ids = try alloc.alloc(TypeId, len);
            defer alloc.free(element_type_ids);
            for (0..len) |i| {
                const elem_obj = c.PyList_GetItem(elts_obj, @intCast(i));
                std.debug.assert(elem_obj != null);
                const expected_elem_type: ?TypeInfo = if (expected_element_ids) |elem_id|
                    ir_builder.program.type_store.get(elem_id[i])
                else
                    null;
                const elem_op = try walkExpr(elem_obj, ir_builder, expected_elem_type, alloc);
                elements[i] = ValueRef{
                    .top = elem_op,
                };
                element_type_ids[i] = elem_op.type;
            }

            const dst = ir_builder.nextTemp();
            const typed_dst: TypedOperand = .{
                .operand = dst,
                .type = try ir_builder.program.type_store.intern(.{ .tuple = element_type_ids }, alloc),
            };
            try ir_builder.emit(.{
                .tuple_literal = .{
                    .dst = typed_dst,
                    .elements = elements,
                },
            }, alloc);
            return typed_dst;
        },
        // Subscript(value=Name(id='items', ctx=Load()), slice=Constant(value=0), ctx=Load())
        .Subscript => {
            const value_obj = c.PyObject_GetAttrString(stmt, "value");
            std.debug.assert(value_obj != null);

            const slice = c.PyObject_GetAttrString(stmt, "slice");

            const value = try walkExpr(value_obj, ir_builder, null, alloc);

            const value_type = ir_builder.program.type_store.get(value.type);
            switch (value_type) {
                .array, .lds_ptr, .fixed_array => {
                    const index = try walkExpr(slice, ir_builder, null, alloc);
                    const elem_type = value_type.getElementType(ir_builder.program.type_store);
                    const elem_id = try ir_builder.program.type_store.intern(elem_type, alloc);

                    const dst: TypedOperand = .{
                        .operand = ir_builder.nextTemp(),
                        .type = elem_id,
                    };
                    try ir_builder.emit(.{ .subscript = .{
                        .dst = dst,
                        .src = value,
                        .index = index,
                    } }, alloc);
                    return dst;
                },
                .tuple => |tuple| {
                    if (getExprKind(slice) != .Constant) {
                        return error.TupleIndexMustBeConstant;
                    }
                    const index = try walkExpr(slice, ir_builder, null, alloc);
                    const index_value_obj = c.PyObject_GetAttrString(slice, "value");
                    std.debug.assert(index_value_obj != null);

                    const raw_index = c.PyLong_AsLong(index_value_obj);
                    const tuple_index: usize = @intCast(raw_index);
                    if (tuple_index < 0) return error.TupleIndexOutOfBounds;
                    if (tuple_index >= tuple.len) return error.TupleIndexOutOfBounds;

                    const dst: TypedOperand = .{
                        .operand = ir_builder.nextTemp(),
                        .type = tuple[tuple_index],
                    };
                    try ir_builder.emit(.{ .subscript = .{
                        .dst = dst,
                        .src = value,
                        .index = index,
                    } }, alloc);
                    return dst;
                },
                .instance => |instance| {
                    const class = ir_builder.getClass(instance.class_id);
                    const getitem_method = class.kind.record.findMethod("__getitem__") orelse {
                        return error.CantFindGetMethod;
                    };
                    const getitem_function = ir_builder.getFunction(getitem_method.function_id) orelse {
                        return error.CantFindGetMethod;
                    };

                    var bindings: TypeBindings = .init(alloc);
                    defer bindings.deinit(alloc);

                    try unifyOrReport(ir_builder, value.type, getitem_function.params[0].type, &bindings, stmt, alloc);
                    const hint = try expectedArgumentType(getitem_function, 1, &bindings, &ir_builder.program.type_store, alloc);
                    const index = try walkExpr(slice, ir_builder, hint, alloc);
                    // FIXME: dont assume __getitem__ only has two args
                    std.debug.assert(getitem_function.params.len == 2);
                    try unifyOrReport(ir_builder, index.type, getitem_function.params[1].type, &bindings, slice, alloc);

                    const return_type = try bindings.inferReturnType(&ir_builder.program, getitem_function, &.{ value, index }, alloc);

                    const dst: TypedOperand = .{
                        .operand = ir_builder.nextTemp(),
                        .type = return_type,
                    };

                    try ir_builder.emit(.{ .subscript = .{
                        .dst = dst,
                        .src = value,
                        .index = index,
                    } }, alloc);

                    return dst;
                },
                else => |e| {
                    std.debug.print("cant handle {s}\n", .{@tagName(e)});
                    return error.UnsupportedIndex;
                },
            }
        },
        .Name => {
            const id_obj = c.PyObject_GetAttrString(stmt, "id");
            std.debug.assert(id_obj != null);

            const id = c.PyUnicode_AsUTF8(id_obj);
            std.debug.assert(id != null);

            const name = std.mem.span(id);
            // resolve local in scope(s)
            if (ir_builder.resolveLocal(name)) |resolved| {
                const scope = &ir_builder.scopes.items[resolved.scope];
                const local_info = &scope.locals.items[resolved.local];
                // closure invoked
                if (resolved.scope != ir_builder.current_scope) {
                    const captured_type_id = (scope.local_values.map.get(resolved.local) orelse {
                        return error.CantFindCapturedValue;
                    }).type;
                    const env_operand = ir_builder.function_closure_env orelse return error.CantFindEnv;
                    const dst: TypedOperand = .{
                        .operand = ir_builder.nextTemp(),
                        .type = captured_type_id,
                    };
                    const captured_type = ir_builder.program.type_store.get(captured_type_id);
                    const idx = try ir_builder.currentFunction().getOrCreateCapture(name, resolved.scope, local_info.id, captured_type, &ir_builder.program.type_store, alloc);
                    const env: TypedOperand = .{
                        .operand = env_operand,
                        .type = try ir_builder.program.type_store.intern(.ptr, alloc),
                    };
                    try ir_builder.emit(.{ .load_capture = .{
                        .dst = dst,
                        .env = env,
                        .index = idx,
                    } }, alloc);
                    return dst;
                }

                // if we've already seen so just return!
                if (ir_builder.currentScope().local_values.map.get(resolved.local)) |value| {
                    return value;
                }

                diagnostics.report(stmt, ir_builder.current_file, "local variable '{s}' may be unset", .{name});
                return error.DiagnosticReported;
            }

            if (ir_builder.currentFunction().findComptimeParam(name)) |param| {
                if (param.value_type) |value_type| {
                    const dst: TypedOperand = .{
                        .operand = ir_builder.nextTemp(),
                        .type = value_type,
                    };
                    try ir_builder.emit(.{ .value_param = .{
                        .dst = dst,
                        .id = param.id,
                    } }, alloc);
                    return dst;
                }
            }

            if (ir_builder.findImportModule(name)) |module_id| {
                return .{
                    .operand = .unknown,
                    .type = try ir_builder.program.type_store.intern(.{ .module = module_id }, alloc),
                };
            }

            const maybe_function = if (ir_builder.findImportedFunction(name)) |imported| blk: {
                break :blk ir_builder.getModuleFunction(imported.id, imported.function_name) orelse {
                    return error.CantFindFunction;
                };
            } else blk: {
                break :blk ir_builder.getModuleFunction(ir_builder.current_module_id, name) orelse
                    ir_builder.findFunction(name);
            };
            if (maybe_function) |function| {
                var params = try alloc.alloc(TypeId, function.params.len);
                defer alloc.free(params);
                for (function.params, 0..) |param, i| {
                    params[i] = param.type;
                }
                const function_dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = try ir_builder.program.type_store.intern(.{ .callable = .{
                        .params = params,
                        .returns = function.return_type,
                    } }, alloc),
                };
                // declare function we will return
                try ir_builder.emit(.{ .lir = .{ .function_ref = .{
                    .dst = function_dst,
                    .label = try alloc.dupe(u8, function.label),
                } } }, alloc);
                return function_dst;
            }
            if (getBuiltinCall(name)) |builtin| {
                const inner: ?TypeInfo = switch (builtin) {
                    .BF16 => .bf16,
                    else => null,
                };
                if (inner) |t| {
                    const type_id = try ir_builder.program.type_store.intern(t, alloc);
                    return .{
                        .operand = .unknown,
                        .type = try ir_builder.program.type_store.intern(.{
                            .meta_type = type_id,
                        }, alloc),
                    };
                }
            }
            diagnostics.report(stmt, ir_builder.current_file, "unknown variable '{s}'", .{name});
            return error.DiagnosticReported;
        },
        // Compare(left=Constant(1),ops=[Lt()],comparators=[Constant(2)])
        .Compare => {
            const left_obj = c.PyObject_GetAttrString(stmt, "left");
            const comparators = c.PyObject_GetAttrString(stmt, "comparators");
            std.debug.assert(left_obj != null);
            std.debug.assert(comparators != null);
            const right_obj = c.PyList_GetItem(comparators, 0);
            std.debug.assert(right_obj != null);

            const lhs = try walkExpr(left_obj, ir_builder, null, alloc);
            const rhs = try walkExpr(right_obj, ir_builder, null, alloc);
            const op = try getCompareOp(stmt);
            // handle overrides of compare operators
            const lhs_type = ir_builder.program.type_store.get(lhs.type);
            const rhs_type = ir_builder.program.type_store.get(rhs.type);
            const result_type: TypeInfo = switch (lhs_type) {
                .instance => |instance| blk: {
                    const class = ir_builder.getClass(instance.class_id);
                    switch (class.kind) {
                        .record => {
                            const func = op.toClassBuiltin() orelse break :blk .bool;
                            const method = class.kind.record.findMethod(func) orelse {
                                if (rhs_type != .instance) {
                                    const lhs_name = try lhs_type.toDisplayName(&ir_builder.program, alloc);
                                    defer alloc.free(lhs_name);
                                    const rhs_name = try rhs_type.toDisplayName(&ir_builder.program, alloc);
                                    defer alloc.free(rhs_name);
                                    std.debug.print("operator `{s}` is not supported between `{s}` and `{s}`\n", .{ op.symbol(), lhs_name, rhs_name });
                                    return error.InvalidComparisonForDefault;
                                }
                                // the deafult comparison ops return bools
                                break :blk .bool;
                            };
                            const function = ir_builder.getFunction(method.function_id) orelse {
                                return error.CantFindFunction;
                            };
                            var bindings: TypeBindings = .init(alloc);
                            defer bindings.deinit(alloc);
                            const return_type = try bindings.inferReturnType(&ir_builder.program, function, &.{ lhs, rhs }, alloc);
                            break :blk ir_builder.program.type_store.get(return_type);
                        },
                        .@"enum" => break :blk .bool,
                    }
                },
                else => .bool,
            };
            const dst: TypedOperand = .{
                .operand = ir_builder.nextTemp(),
                .type = try ir_builder.program.type_store.intern(result_type, alloc),
            };

            try ir_builder.emit(.{ .lir = .{ .binop = .{
                .dst = dst,
                .lhs = lhs,
                .op = .{ .cmp = op },
                .rhs = rhs,
            } } }, alloc);

            return dst;
        },
        .Call => {
            const func = c.PyObject_GetAttrString(stmt, "func");
            std.debug.assert(func != null);
            const func_kind = getPyType(func);

            if (std.mem.eql(u8, func_kind, "Name")) {
                return walkNamedCall(stmt, func, ir_builder, expected_type, &.{}, alloc);
            } else if (std.mem.eql(u8, func_kind, "Attribute")) {
                return walkMethodCall(stmt, func, ir_builder, expected_type, &.{}, alloc);
            } else if (std.mem.eql(u8, func_kind, "Subscript")) {
                return walkGenericCall(stmt, func, ir_builder, expected_type, alloc);
            }
            std.debug.print("unsupported callee type: {s}\n", .{func_kind});
            return error.UnsupportedCallee;
        },
        // IfExp(test=Name(id='c', ctx=Load()), body=Constant(value='FALSE'), orelse=Constant(value='TRUE'))
        .IfExp => {
            const test_obj = c.PyObject_GetAttrString(stmt, "test");
            const body_obj = c.PyObject_GetAttrString(stmt, "body");
            const orelse_obj = c.PyObject_GetAttrString(stmt, "orelse");
            std.debug.assert(test_obj != null);
            std.debug.assert(body_obj != null);
            std.debug.assert(orelse_obj != null);

            const condition = try walkExpr(test_obj, ir_builder, null, alloc);
            const if_value = try walkExpr(body_obj, ir_builder, null, alloc);
            const else_value = try walkExpr(orelse_obj, ir_builder, null, alloc);

            const dst: TypedOperand = .{
                .operand = ir_builder.nextTemp(),
                .type = if_value.type,
            };
            try ir_builder.emit(.{ .lir = .{ .select = .{
                .dst = dst,
                .condition = condition,
                .if_value = .{ .top = if_value },
                .else_value = .{ .top = else_value },
            } } }, alloc);

            return dst;
        },
        .Attribute => {
            const value_ast = c.PyObject_GetAttrString(stmt, "value");
            std.debug.assert(value_ast != null);
            const name_obj = c.PyObject_GetAttrString(stmt, "attr");
            std.debug.assert(name_obj != null);
            const raw_name = c.PyUnicode_AsUTF8(name_obj);
            std.debug.assert(raw_name != null);
            const name = std.mem.span(raw_name);
            // Attribute(value=Name(id='Color', ctx=Load()), attr='RED', ctx=Load())
            if (getExprKind(value_ast) == .Name) {
                const value_obj = c.PyObject_GetAttrString(value_ast, "id");
                std.debug.assert(value_obj != null);
                const value = c.PyUnicode_AsUTF8(value_obj);
                if (ir_builder.findClass(std.mem.span(value))) |class| {
                    switch (class.kind) {
                        .@"enum" => |*info| {
                            const member = info.findMember(name) orelse {
                                std.debug.print("cant find {s}\n", .{name});
                                return error.CantFindEnumMember;
                            };

                            const dst: TypedOperand = .{
                                .operand = ir_builder.nextTemp(),
                                .type = try ir_builder.program.type_store.intern(.{ .@"enum" = class.id }, alloc),
                            };

                            try ir_builder.emit(.{ .lir = .{ .move = .{
                                .dst = dst,
                                .src = .{ .constant = .{ .i64 = member.value } },
                            } } }, alloc);

                            return dst;
                        },
                        .record => return error.NotImpl,
                    }
                }
            }
            // Attribute(value=Name(id='self', ctx=Load()), attr='name', ctx=Store())
            const instance_expr = try walkExpr(value_ast, ir_builder, null, alloc);
            const instance_expr_type = ir_builder.program.type_store.get(instance_expr.type);
            const instance = switch (instance_expr_type) {
                .instance => |id| id,
                else => {
                    const got = try instance_expr_type.toString(ir_builder.program.type_store, alloc);
                    defer alloc.free(got);
                    std.debug.print("attribute must be an instance; got {s}\n", .{got});
                    return error.UnexpectedType;
                },
            };

            const class = ir_builder.getClass(instance.class_id);
            const field_index = class.kind.record.findFieldIdx(name) orelse {
                diagnostics.report(stmt, ir_builder.current_file, "class '{s}' has not attribute '{s}'", .{ class.name, name });
                return error.DiagnosticReported;
            };
            const field = &class.kind.record.fields.items[field_index];
            const resolved_field_type = class.kind.record.resolveFieldType(field, instance, &ir_builder.program.type_store, alloc) catch |err| switch (err) {
                error.ErasedTypeAccess => {
                    diagnostics.report(stmt, ir_builder.current_file, "cannot access field '{s}' through erased type '{s}'", .{ name, class.name });
                    return error.DiagnosticReported;
                },
                else => return err,
            };
            defer resolved_field_type.deinit(alloc);

            const dst: TypedOperand = .{
                .operand = ir_builder.nextTemp(),
                .type = try ir_builder.program.type_store.intern(resolved_field_type, alloc),
            };
            try ir_builder.emit(.{ .field_load = .{
                .dst = dst,
                .instance = instance_expr,
                .field_index = field_index,
            } }, alloc);
            return dst;
        },
        // BoolOp(op=And(), values=[Compare(left=Attribute(value=Name(id='self', ctx=Load()), attr='rows', ctx=Load()), ops=[Eq()], comparators=[Constant(value=1)]), Compare(left=Name(id='rows', ctx=Load()), ops=[NotEq()], comparators=[Constant(value=1)])])
        // a_left a_op a_right <op> b_left b_op b_right
        .BoolOp => {
            const op_obj = c.PyObject_GetAttrString(stmt, "op");
            std.debug.assert(op_obj != null);
            const op = try getBoolOp(getPyType(op_obj));
            switch (op) {
                .And, .Or => {
                    const values_obj = c.PyObject_GetAttrString(stmt, "values");
                    std.debug.assert(values_obj != null);
                    const size = c.PyList_Size(values_obj);
                    std.debug.assert(size >= 2);

                    const lhs_obj = c.PyList_GetItem(values_obj, 0);
                    std.debug.assert(lhs_obj != null);
                    const lhs = try walkExpr(lhs_obj, ir_builder, null, alloc);
                    const lhs_type = ir_builder.program.type_store.get(lhs.type);
                    std.debug.assert(lhs_type == .bool);
                    var result = lhs;
                    var i: isize = 1;
                    while (i < size) : (i += 1) {
                        // FIXME: we should use phis for short circuit semantics
                        const rhs_obj = c.PyList_GetItem(values_obj, i);
                        std.debug.assert(rhs_obj != null);
                        const rhs = try walkExpr(rhs_obj, ir_builder, null, alloc);
                        const rhs_type = ir_builder.program.type_store.get(rhs.type);
                        std.debug.assert(rhs_type == .bool);
                        const dst: TypedOperand = .{
                            .operand = ir_builder.nextTemp(),
                            .type = try ir_builder.program.type_store.intern(.bool, alloc),
                        };
                        const if_value: ValueRef = switch (op) {
                            .And => .{ .top = rhs },
                            // a or b => a ? true : b
                            .Or => .{ .constant = .{ .bool = true } },
                        };
                        const else_value: ValueRef = switch (op) {
                            .And => .{ .constant = .{ .bool = false } },
                            .Or => .{ .top = rhs },
                        };
                        try ir_builder.emit(.{
                            .lir = .{ .select = .{
                                .dst = dst,
                                .condition = result,
                                .if_value = if_value,
                                .else_value = else_value,
                            } },
                        }, alloc);
                        result = dst;
                    }
                    return result;
                },
            }
        },
        // JoinedStr(values=[FormattedValue(value=Attribute(value=Name(id='self', ctx=Load()), attr='name', ctx=Load()), conversion=-1), Constant(value=' says '), FormattedValue(value=Attribute(value=Name(id='self', ctx=Load()), attr='sounds', ctx=Load()), conversion=-1)])
        .FString => {
            const values = c.PyObject_GetAttrString(stmt, "values");
            std.debug.assert(values != null);
            var result: ?TypedOperand = null;
            for (0..@intCast(c.PyList_Size(values))) |i| {
                const value_obj = c.PyList_GetItem(values, @intCast(i));
                std.debug.assert(value_obj != null);
                const value = if (std.mem.eql(u8, getPyType(value_obj), "FormattedValue")) blk: {
                    const inner_value_obj = c.PyObject_GetAttrString(value_obj, "value");
                    std.debug.assert(inner_value_obj != null);
                    const val = try walkExpr(inner_value_obj, ir_builder, null, alloc);
                    break :blk val;
                } else blk: {
                    break :blk try walkExpr(value_obj, ir_builder, null, alloc);
                };
                if (result) |lhs| {
                    const dst: TypedOperand = .{
                        .operand = ir_builder.nextTemp(),
                        .type = lhs.type,
                    };
                    try ir_builder.emit(.{
                        .lir = .{ .binop = .{
                            .dst = dst,
                            .op = .{ .bop = .add },
                            .lhs = lhs,
                            .rhs = value,
                        } },
                    }, alloc);
                    result = dst;
                } else {
                    result = value;
                }
            }
            return result orelse blk: {
                const string = try makeStringLiteral("", &ir_builder.program.type_store, alloc);
                const composite = string.composite;

                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = composite.type,
                };

                try ir_builder.emit(.{ .array_literal = .{
                    .dst = dst,
                    .elements = composite.elements,
                } }, alloc);
                break :blk dst;
            };
        },
        // Lambda(args=arguments(args=[arg(arg='x'), arg(arg='y')]), body=BinOp(left=Name(id='x', ctx=Load()), op=Add(), right=Name(id='y', ctx=Load())))
        .Lambda => {
            const callable_type = expected_type orelse {
                return error.LambdaNeedsTypeDeclared;
            };
            const callable = switch (callable_type) {
                .callable => |callable| callable,
                else => return error.LambdaNeedsCallableType,
            };
            const lambda = c.PyObject_GetAttrString(stmt, "args");
            std.debug.assert(lambda != null);
            const args_obj = c.PyObject_GetAttrString(lambda, "args");
            std.debug.assert(args_obj != null);
            const arity: usize = @intCast(c.PyList_Size(args_obj));
            const params = try alloc.alloc(Param, arity);
            for (0..arity) |i| {
                const arg_obj = c.PyList_GetItem(args_obj, @intCast(i));
                std.debug.assert(arg_obj != null);
                const name_obj = c.PyObject_GetAttrString(arg_obj, "arg");
                std.debug.assert(name_obj != null);
                const name = std.mem.span(c.PyUnicode_AsUTF8(name_obj));
                params[i] = .{
                    .name = try alloc.dupe(u8, name),
                    .type = callable.params[i],
                };
            }
            const id = ir_builder.nextFunctionId();
            const callee_name = try std.fmt.allocPrint(alloc, "__lambda_{d}", .{id});
            defer alloc.free(callee_name);
            const function = try Function.init(
                callee_name,
                id,
                ir_builder.current_module_id,
                ir_builder.current_module_name,
                params,
                try alloc.alloc(ComptimeParam, 0),
                callable.returns,
                ir_builder.function_origin,
                .host,
                false,
                false,
                alloc,
            );
            try ir_builder.program.functions.append(alloc, function);

            // save function state
            const scope_id = try ir_builder.createScope(ir_builder.current_scope, alloc);
            const function_context = ir_builder.enterFunction(id - 1, scope_id);

            // first param is function closure
            const env: TypedOperand = .{
                .operand = ir_builder.nextTemp(),
                .type = try ir_builder.program.type_store.intern(.ptr, alloc),
            };
            try ir_builder.emit(.{ .function_param = .{
                .label = try alloc.dupe(u8, function.label),
                .dst = env,
                .index = 0,
                .name = try alloc.dupe(u8, "__closure_env"),
            } }, alloc);
            ir_builder.function_closure_env = env.operand;

            for (ir_builder.currentFunction().params, 0..) |param, i| {
                const f_dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = param.type,
                };
                try ir_builder.emit(.{
                    .function_param = .{
                        .label = try alloc.dupe(u8, function.label),
                        .dst = f_dst,
                        .name = try alloc.dupe(u8, param.name),
                        // append by one b/c of closure
                        .index = i + @intFromBool(function.captures.items.len > 0),
                    },
                }, alloc);
                const param_type = ir_builder.program.type_store.get(param.type);
                const local = try ir_builder.currentScope().getOrCreateLocal(param.name, param_type, &ir_builder.program.type_store, alloc);
                try ir_builder.currentScope().putLocalValues(local, f_dst);
            }
            const body_obj = c.PyObject_GetAttrString(stmt, "body");
            std.debug.assert(body_obj != null);
            // lambda dont have explicit returns!
            const body = try walkExpr(
                body_obj,
                ir_builder,
                ir_builder.program.type_store.get(callable.returns),
                alloc,
            );
            const body_type = ir_builder.program.type_store.get(body.type);
            // handle null case as no return!
            try ir_builder.emit(.{ .lir = .{ .function_return = .{
                .value = if (body_type != .none) body else null,
            } } }, alloc);

            ir_builder.leaveFunction(function_context);

            const dst: TypedOperand = .{
                .operand = ir_builder.nextTemp(),
                .type = try ir_builder.program.type_store.intern(callable_type, alloc),
            };

            const lambda_function = ir_builder.getFunction(id).?;
            lambda_function.parent_function_id = ir_builder.currentFunction().id;
            var lambda_comptime_params: ArrayList(ComptimeParam) = .empty;

            // propogate env comptime_params
            for (ir_builder.currentFunction().comptime_params) |*type_param| {
                for (lambda_function.captures.items) |capture| {
                    const capture_type = ir_builder.program.type_store.get(capture.type);
                    if (!capture_type.containsGenericVariable(type_param.id, ir_builder.program.type_store)) continue;
                    try lambda_comptime_params.append(alloc, try type_param.clone(alloc));
                    // append a generic variable once hopefully
                    break;
                }
            }
            if (lambda_comptime_params.items.len != 0) {
                alloc.free(lambda_function.comptime_params);
                lambda_function.comptime_params = try lambda_comptime_params.toOwnedSlice(alloc);
            }

            const captures = try alloc.alloc(TypedOperand, lambda_function.captures.items.len);
            for (lambda_function.captures.items, 0..) |capture, i| {
                const scope = &ir_builder.scopes.items[capture.scope];
                const top = scope.local_values.map.get(capture.source) orelse {
                    return error.CantFindLocal;
                };
                captures[i] = top;
            }

            try ir_builder.emit(.{
                .closure_create = .{
                    .dst = dst,
                    .label = try alloc.dupe(u8, lambda_function.label),
                    .captures = captures,
                },
            }, alloc);
            return dst;
        },
        // Dict(keys=[Constant(value='apple'), Constant(value='pear'), Constant(value='pineapple')], values=[Constant(value=3), Constant(value=4), Constant(value=1)])
        .Dict => {
            const keys_obj = c.PyObject_GetAttrString(stmt, "keys");
            std.debug.assert(keys_obj != null);
            const key_count = c.PyList_Size(keys_obj);
            const values_obj = c.PyObject_GetAttrString(stmt, "values");
            std.debug.assert(values_obj != null);
            const value_count = c.PyList_Size(values_obj);
            if (key_count != value_count) {
                return error.InvalidDict;
            }
            var expected_key_type: ?TypeInfo = null;
            var expected_value_type: ?TypeInfo = null;
            if (expected_type) |t| {
                const instance = switch (t) {
                    .instance => |instance| instance,
                    else => return error.TypeMismatch,
                };
                if (instance.args.?.len != 2) return error.TypeMismatch;
                expected_key_type = ir_builder.program.type_store.get(instance.args.?[0].type);
                expected_value_type = ir_builder.program.type_store.get(instance.args.?[1].type);
            }
            const keys = try walkArray(keys_obj, ir_builder, expected_key_type, false, alloc);
            const keys_type = ir_builder.program.type_store.get(keys.type);
            std.debug.assert(keys_type == .array);
            const values = try walkArray(values_obj, ir_builder, expected_value_type, false, alloc);
            const values_type = ir_builder.program.type_store.get(values.type);
            std.debug.assert(values_type == .array);
            const class = ir_builder.findClass("dict") orelse return error.ClassNotLoaded;
            const class_record = &class.kind.record;
            const init_method = class_record.findMethod("__init__") orelse return error.CantFindInit;
            const init_fn = ir_builder.getFunction(init_method.function_id) orelse return error.CantFindFunction;
            var bindings: TypeBindings = .init(alloc);
            defer bindings.deinit(alloc);
            try ir_builder.program.type_store.unify(init_fn.params[1].type, keys.type, &bindings, alloc);
            try ir_builder.program.type_store.unify(init_fn.params[2].type, values.type, &bindings, alloc);
            const dst_args = try alloc.alloc(ConstValue, class_record.comptime_params.len);
            defer alloc.free(dst_args);
            for (class_record.comptime_params, 0..) |type_param, i| {
                const t = bindings.get(type_param.id) orelse return error.CantResolveType;
                dst_args[i] = .{ .type = t.type };
            }
            const dst: TypedOperand = .{
                .operand = ir_builder.nextTemp(),
                .type = try ir_builder.program.type_store.intern(.{ .instance = .{
                    .class_id = class.id,
                    .args = dst_args,
                } }, alloc),
            };
            const args = try alloc.alloc(TypedOperand, 2);
            args[0] = keys;
            args[1] = values;
            try ir_builder.emit(.{ .class_init = .{
                .dst = dst,
                .class_id = class.id,
                .args = args,
            } }, alloc);
            return dst;
        },
        .Unknown => {
            const name = getPyType(stmt);
            std.debug.print("unsupported expr type: {s}: ", .{name});
            printAstDump(stmt);
            return error.ExprUnknown;
        },
    }
}

fn walkArray(elements: *PyObject, ir_builder: *IrBuilder, expected_elem_type: ?TypeInfo, fixed: bool, alloc: std.mem.Allocator) anyerror!TypedOperand {
    const len = c.PyList_Size(elements);
    var result: ArrayList(ValueRef) = .empty;
    errdefer result.deinit(alloc);

    for (0..@intCast(len)) |i| {
        const elem = c.PyList_GetItem(elements, @as(isize, @intCast(i)));
        std.debug.assert(elem != null);
        // [conditional] use constant instead of an operand if we can
        switch (getExprKind(elem)) {
            .Constant => {
                const value = c.PyObject_GetAttrString(elem, "value");

                const constant = try parseConstant(value, expected_elem_type, &ir_builder.program.type_store, alloc);
                switch (constant) {
                    .immediate => |imm| {
                        try result.append(alloc, .{ .constant = imm });
                    },
                    .composite => |comp| {
                        const dst: TypedOperand = .{
                            .operand = ir_builder.nextTemp(),
                            .type = comp.type,
                        };
                        try ir_builder.emit(.{ .array_literal = .{
                            .dst = dst,
                            .elements = comp.elements,
                        } }, alloc);

                        const string = try wrapString(dst, ir_builder, alloc);
                        try result.append(alloc, .{ .top = string });
                    },
                }
            },
            else => {
                const expr = try walkExpr(elem, ir_builder, expected_elem_type, alloc);
                try result.append(alloc, .{ .top = expr });
            },
        }
    }
    const elem_id: TypeId = if (expected_elem_type) |e|
        try ir_builder.program.type_store.intern(e, alloc)
    else if (result.items.len == 0)
        // cant infer type from element so push to later
        try ir_builder.program.type_store.intern(.any, alloc)
    else
        try ir_builder.program.type_store.intern(try result.items[0].toType(ir_builder.program.type_store), alloc);
    const literal_type: TypeInfo = if (fixed)
        .{ .fixed_array = .{ .element = elem_id, .length = .{ .i64 = len } } }
    else
        .{ .array = elem_id };
    const dst_type: TypeId = try ir_builder.program.type_store.intern(literal_type, alloc);

    const array: TypedOperand = .{
        .operand = ir_builder.nextTemp(),
        .type = dst_type,
    };
    try ir_builder.emit(.{ .array_literal = .{
        .dst = array,
        .elements = try result.toOwnedSlice(alloc),
    } }, alloc);
    return array;
}

// Expr(value=Call(func=Name(id="print"),args=[BinOp(...)]))
fn walkNamedCall(
    stmt: *PyObject,
    func: *PyObject,
    ir_builder: *IrBuilder,
    expected_type: ?TypeInfo,
    comptime_args: []const ConstValue,
    alloc: std.mem.Allocator,
) anyerror!TypedOperand {
    const func_id = c.PyObject_GetAttrString(func, "id");
    std.debug.assert(func_id != null);

    const name = c.PyUnicode_AsUTF8(func_id);
    std.debug.assert(name != null);

    const args = c.PyObject_GetAttrString(stmt, "args");
    std.debug.assert(args != null);

    // T(%temp)
    if (ir_builder.getActiveParmType(std.mem.span(name))) |param| {
        const value_count = c.PyList_Size(args);
        if (value_count != 1) {
            diagnostics.report(stmt, ir_builder.current_file, "cast to '{s}' expects one value, got {d}", .{ std.mem.span(name), value_count });
            return error.DiagnosticReported;
        }

        const arg = c.PyList_GetItem(args, 0);
        const src = try walkExpr(arg, ir_builder, null, alloc);
        const dst: TypedOperand = .{
            .operand = ir_builder.nextTemp(),
            .type = try ir_builder.program.type_store.intern(.{ .type_variable = .{
                .id = param.id,
                .name = param.name,
            } }, alloc),
        };
        try ir_builder.emit(.{ .lir = .{ .cast = .{
            .dst = dst,
            .src = src,
        } } }, alloc);
        return dst;
    }

    const builtin = getBuiltinCall(std.mem.span(name));

    if (builtin) |b| {
        switch (b) {
            .Print => {
                std.debug.assert(c.PyList_Size(args) == 1);
                const arg0 = c.PyList_GetItem(args, 0);
                std.debug.assert(arg0 != null);
                const src = try walkExpr(arg0, ir_builder, null, alloc);

                const keywords = c.PyObject_GetAttrString(stmt, "keywords");
                std.debug.assert(keywords != null);
                var end: ?TypedOperand = null;
                const keyword_length = c.PyList_Size(keywords);
                std.debug.assert(keyword_length == 0 or keyword_length == 1);
                if (keyword_length == 1) {
                    const end_obj = c.PyList_GetItem(keywords, 0);
                    std.debug.assert(end_obj != null);
                    const arg_obj = c.PyObject_GetAttrString(end_obj, "arg");
                    std.debug.assert(arg_obj != null);
                    const label = c.PyUnicode_AsUTF8(arg_obj);
                    if (!std.mem.eql(u8, std.mem.span(label), "end")) {
                        return error.ExpectedEnd;
                    }
                    const end_value_obj = c.PyObject_GetAttrString(end_obj, "value");
                    std.debug.assert(end_value_obj != null);
                    end = try walkExpr(end_value_obj, ir_builder, null, alloc);
                }
                // FIXME: hack bc of print/func pass orders
                if (end == null) {
                    const literal = try makeStringLiteral("\n", &ir_builder.program.type_store, alloc);
                    const composite = literal.composite;
                    const buffer: TypedOperand = .{
                        .operand = ir_builder.nextTemp(),
                        .type = composite.type,
                    };
                    try ir_builder.emit(.{ .array_literal = .{
                        .dst = buffer,
                        .elements = composite.elements,
                    } }, alloc);
                    end = try wrapString(buffer, ir_builder, alloc);
                }
                const src_type = ir_builder.program.type_store.get(src.type);
                switch (src_type) {
                    .instance => {
                        const class = ir_builder.getClass(src_type.instance.class_id);
                        const method = class.kind.record.findMethod("__print__") orelse {
                            std.debug.print("cant find __print__ for {s}\n", .{class.name});
                            return error.CantFindPrint;
                        };
                        const f_args = if (end) |e| blk: {
                            var res = try alloc.alloc(TypedOperand, 2);
                            res[0] = src;
                            res[1] = e;
                            break :blk res;
                        } else blk: {
                            var res = try alloc.alloc(TypedOperand, 2);
                            res[0] = src;
                            // default param of "\n" handled manually
                            const str = try makeStringLiteral("\n", &ir_builder.program.type_store, alloc);
                            const composite = str.composite;
                            const default_end: TypedOperand = .{
                                .operand = ir_builder.nextTemp(),
                                .type = composite.type,
                            };
                            res[1] = default_end;
                            try ir_builder.emit(.{ .array_literal = .{
                                .dst = default_end,
                                .elements = composite.elements,
                            } }, alloc);
                            break :blk res;
                        };
                        try ir_builder.emit(.{ .lir = .{ .function_call = .{
                            .dst = null,
                            .callee = .{
                                .direct = try alloc.dupe(u8, method.function_label),
                            },
                            .args = f_args,
                        } } }, alloc);
                    },
                    else => {
                        try ir_builder.emit(.{ .print = .{
                            .src = src,
                            .end = end,
                        } }, alloc);
                    },
                }

                return .{
                    .operand = .unknown,
                    .type = try ir_builder.program.type_store.intern(.any, alloc),
                };
            },
            .Write => {
                std.debug.assert(c.PyList_Size(args) == 3);
                const arg0 = c.PyList_GetItem(args, 0);
                std.debug.assert(arg0 != null);
                const fd = try walkExpr(arg0, ir_builder, null, alloc);
                const arg1 = c.PyList_GetItem(args, 1);
                std.debug.assert(arg1 != null);
                const buf = try walkExpr(arg1, ir_builder, null, alloc);
                const arg2 = c.PyList_GetItem(args, 2);
                std.debug.assert(arg2 != null);
                const len = try walkExpr(arg2, ir_builder, null, alloc);

                const buf_type = ir_builder.program.type_store.get(buf.type);
                switch (buf_type) {
                    .array => {
                        // gross but we need to increment past the book keeping size value
                        const eight: TypedOperand = .{
                            .operand = ir_builder.nextTemp(),
                            .type = try ir_builder.program.type_store.intern(.i64, alloc),
                        };
                        try ir_builder.emit(.{ .lir = .{ .move = .{
                            .dst = eight,
                            .src = .{ .constant = .{ .i64 = 8 } },
                        } } }, alloc);
                        const data: TypedOperand = .{
                            .operand = ir_builder.nextTemp(),
                            .type = try ir_builder.program.type_store.intern(.ptr, alloc),
                        };
                        // write returns a pointer
                        try ir_builder.emit(.{ .lir = .{ .binop = .{
                            .dst = data,
                            .lhs = buf,
                            .op = .{ .bop = .add },
                            .rhs = eight,
                        } } }, alloc);
                        const write_args = try alloc.alloc(TypedOperand, 3);
                        write_args[0] = fd;
                        write_args[1] = data;
                        write_args[2] = len;
                        try ir_builder.emit(.{ .lir = .{ .function_call = .{
                            .dst = null,
                            .args = write_args,
                            .callee = .{ .direct = try alloc.dupe(u8, "write") },
                        } } }, alloc);
                    },
                    .instance => |instance| {
                        const class = ir_builder.getClassRecord(instance.class_id);
                        const method = class.findMethod("__write__") orelse {
                            return error.CantFindWrite;
                        };
                        const write_args = try alloc.alloc(TypedOperand, 3);
                        write_args[0] = buf; // self
                        write_args[1] = fd;
                        write_args[2] = len;

                        try ir_builder.emit(.{ .lir = .{ .function_call = .{
                            .dst = null,
                            .callee = .{ .direct = try alloc.dupe(u8, method.function_label) },
                            .args = write_args,
                        } } }, alloc);
                    },
                    else => |e| {
                        std.debug.print("cant write type {s}\n", .{@tagName(e)});
                        return error.UnsupportedWriteType;
                    },
                }
                return .{
                    .operand = .unknown,
                    .type = try ir_builder.program.type_store.intern(.none, alloc),
                };
            },
            .OpenAt => {
                std.debug.assert(c.PyList_Size(args) == 4);
                const arg0 = c.PyList_GetItem(args, 0);
                std.debug.assert(arg0 != null);
                const dirfd = try walkExpr(arg0, ir_builder, .i32, alloc);
                const arg1 = c.PyList_GetItem(args, 1);
                std.debug.assert(arg1 != null);
                const path = try walkExpr(arg1, ir_builder, null, alloc);
                const arg2 = c.PyList_GetItem(args, 2);
                std.debug.assert(arg2 != null);
                const flags = try walkExpr(arg2, ir_builder, .i32, alloc);
                const arg3 = c.PyList_GetItem(args, 3);
                std.debug.assert(arg3 != null);
                const mode = try walkExpr(arg3, ir_builder, .i32, alloc);

                const path_type = ir_builder.program.type_store.get(path.type);
                switch (path_type) {
                    .instance => |instance| {
                        const class = ir_builder.getClassRecord(instance.class_id);
                        const method = class.findMethod("__openat__") orelse {
                            return error.CantFindWrite;
                        };
                        const openat_args = try alloc.alloc(TypedOperand, 4);
                        openat_args[0] = path; // self
                        openat_args[1] = dirfd;
                        openat_args[2] = flags;
                        openat_args[3] = mode;

                        const dst: TypedOperand = .{
                            .operand = ir_builder.nextTemp(),
                            .type = try ir_builder.program.type_store.intern(.i32, alloc),
                        };
                        try ir_builder.emit(.{ .lir = .{ .function_call = .{
                            .dst = dst,
                            .callee = .{ .direct = try alloc.dupe(u8, method.function_label) },
                            .args = openat_args,
                        } } }, alloc);
                        return dst;
                    },
                    .array => {
                        const dst: TypedOperand = .{
                            .operand = ir_builder.nextTemp(),
                            .type = try ir_builder.program.type_store.intern(.i32, alloc),
                        };
                        const eight: TypedOperand = .{
                            .operand = ir_builder.nextTemp(),
                            .type = try ir_builder.program.type_store.intern(.i64, alloc),
                        };
                        try ir_builder.emit(.{ .lir = .{ .move = .{
                            .dst = eight,
                            .src = .{ .constant = .{ .i64 = 8 } },
                        } } }, alloc);
                        const data: TypedOperand = .{
                            .operand = ir_builder.nextTemp(),
                            .type = try ir_builder.program.type_store.intern(.ptr, alloc),
                        };
                        // read returns a pointer
                        try ir_builder.emit(.{ .lir = .{ .binop = .{
                            .dst = data,
                            .lhs = path,
                            .op = .{ .bop = .add },
                            .rhs = eight,
                        } } }, alloc);
                        const openat_args = try alloc.alloc(TypedOperand, 4);
                        openat_args[0] = dirfd;
                        openat_args[1] = data;
                        openat_args[2] = flags;
                        openat_args[3] = mode;
                        try ir_builder.emit(.{ .lir = .{ .function_call = .{
                            .dst = dst,
                            .args = openat_args,
                            .callee = .{ .direct = try alloc.dupe(u8, "openat") },
                        } } }, alloc);
                        return dst;
                    },
                    else => return error.InvalidPath,
                }
            },
            .Read => {
                std.debug.assert(c.PyList_Size(args) == 3);
                const arg0 = c.PyList_GetItem(args, 0);
                std.debug.assert(arg0 != null);
                const fd = try walkExpr(arg0, ir_builder, .i32, alloc);
                const arg1 = c.PyList_GetItem(args, 1);
                std.debug.assert(arg1 != null);
                const buf = try walkExpr(arg1, ir_builder, .ptr, alloc);
                const arg2 = c.PyList_GetItem(args, 2);
                std.debug.assert(arg2 != null);
                const count = try walkExpr(arg2, ir_builder, .i64, alloc);

                const buf_type = ir_builder.program.type_store.get(buf.type);
                switch (buf_type) {
                    .array => {
                        // gross but we need to increment past the book keeping size value
                        const eight: TypedOperand = .{
                            .operand = ir_builder.nextTemp(),
                            .type = try ir_builder.program.type_store.intern(.i64, alloc),
                        };
                        try ir_builder.emit(.{ .lir = .{ .move = .{
                            .dst = eight,
                            .src = .{ .constant = .{ .i64 = 8 } },
                        } } }, alloc);
                        const data: TypedOperand = .{
                            .operand = ir_builder.nextTemp(),
                            .type = try ir_builder.program.type_store.intern(.ptr, alloc),
                        };
                        // read returns a pointer
                        try ir_builder.emit(.{ .lir = .{ .binop = .{
                            .dst = data,
                            .lhs = buf,
                            .op = .{ .bop = .add },
                            .rhs = eight,
                        } } }, alloc);

                        const read_args = try alloc.alloc(TypedOperand, 3);
                        read_args[0] = fd;
                        read_args[1] = data;
                        read_args[2] = count;
                        const dst: TypedOperand = .{
                            .operand = ir_builder.nextTemp(),
                            .type = try ir_builder.program.type_store.intern(.i64, alloc),
                        };
                        try ir_builder.emit(.{ .lir = .{ .function_call = .{
                            .dst = dst,
                            .args = read_args,
                            .callee = .{ .direct = try alloc.dupe(u8, "read") },
                        } } }, alloc);
                        return dst;
                    },
                    else => |e| {
                        std.debug.print("cant write type {s}\n", .{@tagName(e)});
                        return error.UnsupportedWriteType;
                    },
                }
            },
            .Close => {
                std.debug.assert(c.PyList_Size(args) == 1);
                const arg0 = c.PyList_GetItem(args, 0);
                std.debug.assert(arg0 != null);
                const fd = try walkExpr(arg0, ir_builder, .i32, alloc);

                const close_args = try alloc.alloc(TypedOperand, 1);
                close_args[0] = fd;

                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = try ir_builder.program.type_store.intern(.i32, alloc),
                };
                try ir_builder.emit(.{ .lir = .{ .function_call = .{
                    .dst = dst,
                    .args = close_args,
                    .callee = .{ .direct = try alloc.dupe(u8, "close") },
                } } }, alloc);
                return dst;
            },
            .LSeek => {
                std.debug.assert(c.PyList_Size(args) == 3);
                const arg0 = c.PyList_GetItem(args, 0);
                std.debug.assert(arg0 != null);
                const fd = try walkExpr(arg0, ir_builder, .i32, alloc);
                const arg1 = c.PyList_GetItem(args, 1);
                std.debug.assert(arg1 != null);
                const offset = try walkExpr(arg1, ir_builder, .i64, alloc);
                const arg2 = c.PyList_GetItem(args, 2);
                std.debug.assert(arg2 != null);
                const whence = try walkExpr(arg2, ir_builder, .i32, alloc);

                const seek_args = try alloc.alloc(TypedOperand, 3);
                seek_args[0] = fd;
                seek_args[1] = offset;
                seek_args[2] = whence;

                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = try ir_builder.program.type_store.intern(.i64, alloc),
                };
                try ir_builder.emit(.{ .lir = .{ .function_call = .{
                    .dst = dst,
                    .args = seek_args,
                    .callee = .{ .direct = try alloc.dupe(u8, "lseek") },
                } } }, alloc);
                return dst;
            },
            .Len => {
                std.debug.assert(c.PyList_Size(args) == 1);
                const arg0 = c.PyList_GetItem(args, 0);
                std.debug.assert(arg0 != null);
                const value = try walkExpr(arg0, ir_builder, null, alloc);
                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    // HACK: dont hardcode width
                    .type = try ir_builder.program.type_store.intern(.i32, alloc),
                };
                try ir_builder.emit(.{ .len = .{
                    .dst = dst,
                    .src = value,
                } }, alloc);
                return dst;
            },
            // Call(func=Name(id='range', ctx=Load()), args=[Constant(value=0), Constant(value=10)])
            .Range => {
                const bounds: RangeBounds = switch (c.PyList_Size(args)) {
                    1 => blk: {
                        const endItem = c.PyList_GetItem(args, 0);
                        std.debug.assert(endItem != null);
                        const end = try walkExpr(endItem, ir_builder, null, alloc);

                        const start: TypedOperand = .{
                            .operand = ir_builder.nextTemp(),
                            .type = end.type,
                        };
                        const start_type = ir_builder.program.type_store.get(start.type);
                        const zero: ConstValue = switch (start_type) {
                            .i64 => .{ .i64 = 0 },
                            .i32 => .{ .i32 = 0 },
                            else => return error.InvalidRangeType,
                        };
                        try ir_builder.emit(.{ .lir = .{ .move = .{
                            .dst = start,
                            .src = .{ .constant = zero },
                        } } }, alloc);

                        break :blk .{
                            .start = start,
                            .end = end,
                        };
                    },
                    2 => blk: {
                        const startItem = c.PyList_GetItem(args, 0);
                        std.debug.assert(startItem != null);
                        const start = try walkExpr(startItem, ir_builder, null, alloc);
                        const endItem = c.PyList_GetItem(args, 1);
                        std.debug.assert(endItem != null);
                        const end = try walkExpr(endItem, ir_builder, null, alloc);
                        break :blk RangeBounds{ .start = start, .end = end };
                    },
                    else => return error.InvalidBounds,
                };

                const dst = ir_builder.nextTemp();

                const type_: TypeInfo = .{
                    .lazy = try ir_builder.program.type_store.intern(.{
                        .iterable = bounds.end.type,
                    }, alloc),
                };
                const typed_dst: TypedOperand = .{
                    .operand = dst,
                    .type = try ir_builder.program.type_store.intern(type_, alloc),
                };
                try ir_builder.emit(.{ .range = .{
                    .dst = typed_dst,
                    .start = bounds.start,
                    .end = bounds.end,
                } }, alloc);
                return typed_dst;
            },
            .Int, .I32, .Float, .F32, .F16, .BF16, .Char => |t| {
                std.debug.assert(c.PyList_Size(args) == 1);
                const arg0 = c.PyList_GetItem(args, 0);
                std.debug.assert(arg0 != null);
                const dst_type: TypeInfo = switch (t) {
                    .Int => .i64,
                    .I32 => .i32,
                    .Float => .f64,
                    .F32 => .f32,
                    .F16 => .f16,
                    .BF16 => .bf16,
                    .Char => .char,
                    else => unreachable,
                };
                const value = try walkExpr(arg0, ir_builder, null, alloc);
                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = try ir_builder.program.type_store.intern(dst_type, alloc),
                };
                try ir_builder.emit(.{ .lir = .{ .cast = .{
                    .dst = dst,
                    .src = value,
                } } }, alloc);
                return dst;
            },
            .GlobalIdx, .LocalIdx => |f| {
                if (c.PyList_Size(args) != 1) {
                    std.debug.print("must have exactly 1 arg\n", .{});
                    return error.InvalidGlobalIdx;
                }
                const arg_obj = c.PyList_GetItem(args, 0);
                const arg = try walkExpr(arg_obj, ir_builder, null, alloc);

                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = try ir_builder.program.type_store.intern(.i32, alloc),
                };

                switch (f) {
                    .GlobalIdx => {
                        try ir_builder.emit(.{ .global_idx = .{
                            .dst = dst,
                            .axis = .{ .top = arg },
                        } }, alloc);
                    },
                    .LocalIdx => {
                        try ir_builder.emit(.{ .local_idx = .{
                            .dst = dst,
                            .axis = .{ .top = arg },
                        } }, alloc);
                    },
                    else => unreachable,
                }

                return dst;
            },
            .Max => {
                std.debug.assert(c.PyList_Size(args) == 2);
                const lhs_obj = c.PyList_GetItem(args, 0);
                const lhs = try walkExpr(lhs_obj, ir_builder, expected_type, alloc);
                const lhs_type = ir_builder.program.type_store.get(lhs.type);
                const rhs_obj = c.PyList_GetItem(args, 1);
                const rhs = try walkExpr(rhs_obj, ir_builder, lhs_type, alloc);
                const rhs_type = ir_builder.program.type_store.get(rhs.type);

                if (!lhs_type.equal(rhs_type)) {
                    const lhs_type_str = try lhs_type.toString(ir_builder.program.type_store, alloc);
                    defer alloc.free(lhs_type_str);
                    const rhs_type_str = try rhs_type.toString(ir_builder.program.type_store, alloc);
                    defer alloc.free(rhs_type_str);
                    std.debug.print("lhs type ({s}) and rhs type ({s}) do not match\n", .{ lhs_type_str, rhs_type_str });
                    return error.MatchTypesDontMatch;
                }

                const compare: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = try ir_builder.program.type_store.intern(.bool, alloc),
                };

                try ir_builder.emit(.{ .lir = .{ .binop = .{
                    .dst = compare,
                    .lhs = lhs,
                    .op = .{ .cmp = .gt },
                    .rhs = rhs,
                } } }, alloc);

                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = lhs.type,
                };

                try ir_builder.emit(.{ .lir = .{ .select = .{
                    .dst = dst,
                    .condition = compare,
                    .if_value = .{ .top = lhs },
                    .else_value = .{ .top = rhs },
                } } }, alloc);

                return dst;
            },
            .Exp, .Log, .Cos, .SRand, .Atoi => |intrin| {
                std.debug.assert(c.PyList_Size(args) == 1);
                const arg = c.PyList_GetItem(args, 0);
                std.debug.assert(arg != null);
                const callee_arg = try walkExpr(arg, ir_builder, null, alloc);
                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = switch (intrin) {
                        .Atoi => try ir_builder.program.type_store.intern(.i32, alloc),
                        else => callee_arg.type,
                    },
                };
                const op: Intrinsic = switch (intrin) {
                    .Exp => .exp,
                    .Log => .log,
                    .Cos => .cos,
                    .SRand => .srand,
                    .Atoi => .atoi,
                    else => unreachable,
                };
                const c_args = try alloc.alloc(TypedOperand, 1);
                c_args[0] = callee_arg;
                try ir_builder.emit(.{ .instrinsic_call = .{
                    .dst = dst,
                    .op = op,
                    .args = c_args,
                } }, alloc);
                return dst;
            },
            .Rand => {
                std.debug.assert(c.PyList_Size(args) == 0);
                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = try ir_builder.program.type_store.intern(.i32, alloc),
                };
                try ir_builder.emit(.{ .instrinsic_call = .{
                    .dst = dst,
                    .op = .rand,
                    .args = &.{},
                } }, alloc);
                return dst;
            },
            .Sqrt, .Exp2 => |uop| {
                std.debug.assert(c.PyList_Size(args) == 1);
                const arg = c.PyList_GetItem(args, 0);
                std.debug.assert(arg != null);
                const callee_arg = try walkExpr(arg, ir_builder, null, alloc);
                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = callee_arg.type,
                };
                const op: UnaryOp = switch (uop) {
                    .Sqrt => .sqrt,
                    .Exp2 => .exp2,
                    else => unreachable,
                };
                try ir_builder.emit(.{ .lir = .{ .unaryop = .{
                    .dst = dst,
                    .op = op,
                    .src = callee_arg,
                } } }, alloc);
                return dst;
            },
            .Type => {
                std.debug.assert(c.PyList_Size(args) == 1);
                const arg = c.PyList_GetItem(args, 0);
                std.debug.assert(arg != null);
                const value = try walkExpr(arg, ir_builder, null, alloc);
                const value_type = ir_builder.program.type_store.get(value.type);

                const type_name = try value_type.toDisplayName(&ir_builder.program, alloc);
                defer alloc.free(type_name);

                const string = try makeStringLiteral(type_name, &ir_builder.program.type_store, alloc);
                const composite = string.composite;
                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = composite.type,
                };
                try ir_builder.emit(.{ .array_literal = .{
                    .dst = dst,
                    .elements = composite.elements,
                } }, alloc);
                return try wrapString(dst, ir_builder, alloc);
            },
            .Hash => {
                std.debug.assert(c.PyList_Size(args) == 1);
                const arg = c.PyList_GetItem(args, 0);
                std.debug.assert(arg != null);
                const value = try walkExpr(arg, ir_builder, null, alloc);

                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = try ir_builder.program.type_store.intern(.i64, alloc),
                };

                try ir_builder.emit(.{ .hash = .{
                    .dst = dst,
                    .src = value,
                } }, alloc);
                return dst;
            },
            .ArrayEmpty => {
                std.debug.assert(c.PyList_Size(args) == 1);
                const arg = c.PyList_GetItem(args, 0);
                std.debug.assert(arg != null);
                const value = try walkExpr(arg, ir_builder, .i64, alloc);

                const t = expected_type orelse return error.TypeNotFound;
                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = try ir_builder.program.type_store.intern(t, alloc),
                };
                try ir_builder.emit(.{ .array_alloc = .{
                    .dst = dst,
                    .len = value,
                } }, alloc);

                return dst;
            },
            .WorkgroupAlloc => {
                std.debug.assert(c.PyList_Size(args) == 1);
                const arg = c.PyList_GetItem(args, 0);
                std.debug.assert(arg != null);
                const value = try walkExpr(arg, ir_builder, .i64, alloc);

                const t = expected_type orelse return error.TypeNotFound;
                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = try ir_builder.program.type_store.intern(t, alloc),
                };
                try ir_builder.emit(.{ .workgroup_alloc = .{
                    .dst = dst,
                    .byte_count = .{ .top = value },
                } }, alloc);

                return dst;
            },
            .WorkgroupBarrier => {
                std.debug.assert(c.PyList_Size(args) == 0);

                try ir_builder.emit(.{ .lir = .{
                    .waitcnt = .{ .lgkmcnt = 0 },
                } }, alloc);
                try ir_builder.emit(.{ .lir = .s_barrier }, alloc);

                return .{
                    .operand = .unknown,
                    .type = try ir_builder.program.type_store.intern(.none, alloc),
                };
            },
            .GpuWait => {
                const size: usize = @intCast(c.PyList_Size(args));
                std.debug.assert(size == 0 or size == 1);
                const fc_args = try alloc.alloc(TypedOperand, size);
                if (size == 1) {
                    const arg_obj = c.PyList_GetItem(args, 0);
                    std.debug.assert(arg_obj != null);
                    const arg = try walkExpr(arg_obj, ir_builder, null, alloc);
                    fc_args[0] = arg;
                }
                try ir_builder.emit(.{ .lir = .{ .function_call = .{
                    .dst = null,
                    .args = fc_args,
                    .callee = .{ .direct = try alloc.dupe(u8, "gpu_wait") },
                } } }, alloc);
                return .{
                    .operand = .unknown,
                    .type = try ir_builder.program.type_store.intern(.bool, alloc),
                };
            },
            .Cast => {
                std.debug.assert(c.PyList_Size(args) == 2);
                const arg0 = c.PyList_GetItem(args, 0);
                std.debug.assert(arg0 != null);
                const target_type = try parseTypeAnnotation(arg0, ir_builder, alloc);
                defer target_type.deinit(alloc);
                const arg1 = c.PyList_GetItem(args, 1);
                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = try ir_builder.program.type_store.intern(target_type, alloc),
                };
                const src = try walkExpr(arg1, ir_builder, target_type, alloc);
                try ir_builder.emit(.{ .lir = .{ .move = .{
                    .dst = dst,
                    .src = .{ .top = src },
                } } }, alloc);
                return dst;
            },
            .SizeOf => {
                if (c.PyList_Size(args) != 1) return error.InvalidArgCount;
                const arg = c.PyList_GetItem(args, 0) orelse return error.InvalidArgCount;
                const operand_type = try parseTypeAnnotation(arg, ir_builder, alloc);
                errdefer operand_type.deinit(alloc);

                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = try ir_builder.program.type_store.intern(.i64, alloc),
                };
                try ir_builder.emit(.{ .size_of = .{
                    .dst = dst,
                    .operand_type = operand_type,
                } }, alloc);
                return dst;
            },
        }
    }
    // class constructor
    const constructor_init = if (ir_builder.findClassRecord(std.mem.span(name))) |class| blk: {
        const init_method = class.findMethod("__init__") orelse {
            diagnostics.report(stmt, ir_builder.current_file, "class '{s}' has no __init__ method", .{name});
            return error.DiagnosticReported;
        };
        break :blk ir_builder.getFunction(init_method.function_id) orelse {
            return error.CantFindInit;
        };
    } else null;

    var constructor_bindings: TypeBindings = .init(alloc);
    defer constructor_bindings.deinit(alloc);
    if (constructor_init) |init| {
        const expected = init.params.len;
        const actual = c.PyList_Size(args);
        // self results in +1
        if (expected != actual + 1) {
            diagnostics.report(stmt, ir_builder.current_file, "'{s}' expected {d} arguments but got {d}", .{ name, expected, actual });
            return error.DiagnosticReported;
        }
        // bind constructor generics!
        if (expected_type) |t| {
            if (t == .instance) {
                try ir_builder.program.type_store.unify(
                    init.params[0].type,
                    try ir_builder.program.type_store.intern(t, alloc),
                    &constructor_bindings,
                    alloc,
                );
            }
        }
    }

    // arguments are params only declared at call site
    var arguments: ArrayList(TypedOperand) = .empty;
    errdefer arguments.deinit(alloc);
    // get function type
    const name_slice = std.mem.span(name);
    const direct_callee = if (ir_builder.findImportedFunction(name_slice)) |imported|
        ir_builder.getModuleFunction(imported.id, imported.function_name)
    else
        // in the scenario of a conflict, we want to prefer our module over runtime
        ir_builder.getModuleFunction(ir_builder.current_module_id, name_slice) orelse
            ir_builder.findFunction(name_slice);

    if (direct_callee) |function| {
        const count = c.PyList_Size(args);
        if (function.kind != .gpu_kernel) {
            if (count != function.params.len) {
                return error.InvalidArgCount;
            }
        } else if (count != function.params.len + 1 and count != function.params.len + 2) {
            return error.InvalidArgCount;
        }
    }

    for (0..@intCast(c.PyList_Size(args))) |i| {
        const arg_obj = c.PyList_GetItem(args, @intCast(i));
        std.debug.assert(arg_obj != null);
        const param_type: ?TypeId = if (constructor_init) |init|
            init.params[i + 1].type
        else if (direct_callee) |function|
            // hack to protect against type inference on work_items
            if (function.kind == .gpu_kernel and i >= function.params.len)
                null
            else
                function.params[i].type
        else
            null;
        // handle generics in expected_type
        const resolved_param_type: ?TypeInfo = if (param_type) |id| blk: {
            const tid = ir_builder.program.type_store.substitute(id, &constructor_bindings, alloc) catch |err| switch (err) {
                error.ExpectedBinding => break :blk null,
                else => return err,
            };
            break :blk ir_builder.program.type_store.get(tid);
        } else null;
        const arg = try walkExpr(arg_obj, ir_builder, resolved_param_type, alloc);
        try arguments.append(alloc, arg);
        if (constructor_init) |init| {
            const param = init.params[i + 1];
            ir_builder.program.type_store.unify(param.type, arg.type, &constructor_bindings, alloc) catch |err| {
                if (err != error.TypeMismatch) return err;
                const actual = ir_builder.program.type_store.get(param.type);
                const expected = ir_builder.program.type_store.get(arg.type);
                if (!actual.equal(expected)) {
                    const at = try actual.toDisplayName(&ir_builder.program, alloc);
                    defer alloc.free(at);
                    const et = try expected.toDisplayName(&ir_builder.program, alloc);
                    defer alloc.free(et);
                    diagnostics.report(arg_obj, ir_builder.current_file, "'{s}' argument '{s}' expects {s}, got {s}", .{ name_slice, param.name, at, et });
                    return error.DiagnosticReported;
                }
            };
        }
    }

    if (ir_builder.getLocal(name_slice) catch null) |local_id| {
        if (ir_builder.currentScope().local_values.map.get(local_id)) |callee| {
            const callee_type = ir_builder.program.type_store.get(callee.type);
            switch (callee_type) {
                .callable => {
                    const return_type = ir_builder.program.type_store.get(callee_type.callable.returns);
                    const maybe_dst: ?TypedOperand = if (return_type == .none)
                        null
                    else
                        .{
                            .operand = ir_builder.nextTemp(),
                            .type = try ir_builder.program.type_store.intern(return_type, alloc),
                        };

                    try ir_builder.emit(.{
                        .closure_call = .{
                            .callee = callee,
                            .dst = maybe_dst,
                            .args = try arguments.toOwnedSlice(alloc),
                        },
                    }, alloc);

                    if (maybe_dst) |dst| return dst;
                    return TypedOperand{
                        .operand = .unknown,
                        .type = try ir_builder.program.type_store.intern(.none, alloc),
                    };
                },
                .meta_type => |m| {
                    if (arguments.items.len != 1) {
                        return error.InvalidArgCount;
                    }

                    const dst: TypedOperand = .{
                        .operand = ir_builder.nextTemp(),
                        .type = m,
                    };

                    try ir_builder.emit(.{ .lir = .{ .cast = .{
                        .dst = dst,
                        .src = arguments.items[0],
                    } } }, alloc);
                    arguments.deinit(alloc);
                    return dst;
                },
                else => {},
            }
        }
    }

    if (direct_callee) |function| {
        const return_type = try resolveCallReturnType(function, arguments.items, comptime_args, &ir_builder.program, alloc);
        return emitResolvedCall(function, &arguments, comptime_args, ir_builder, return_type, alloc);
    }

    // class constructor
    if (ir_builder.findClass(name_slice)) |class| {
        const init = constructor_init orelse return error.CantFindInit;

        for (init.params[1..], arguments.items) |param, arg| {
            try ir_builder.program.type_store.unify(param.type, arg.type, &constructor_bindings, alloc);
        }

        const instance_args = try alloc.alloc(ConstValue, class.kind.record.comptime_params.len);
        defer alloc.free(instance_args);

        for (class.kind.record.comptime_params, 0..) |type_param, i| {
            const bound = constructor_bindings.get(type_param.id) orelse {
                return error.ExpectedBinding;
            };
            instance_args[i] = bound;
        }

        const dst: TypedOperand = .{
            .operand = ir_builder.nextTemp(),
            .type = try ir_builder.program.type_store.intern(.{
                .instance = .{
                    .class_id = class.id,
                    .args = instance_args,
                },
            }, alloc),
        };
        try ir_builder.emit(.{ .class_init = .{
            .dst = dst,
            .class_id = class.id,
            .args = try arguments.toOwnedSlice(alloc),
        } }, alloc);
        return dst;
    }

    diagnostics.report(stmt, ir_builder.current_file, "cannot find function '{s}'", .{name});
    return error.DiagnosticReported;
}

// Call(func=Attribute(value=Name(id='audi', ctx=Load()), attr='print_speed', ctx=Load()))
fn walkMethodCall(
    stmt: *PyObject,
    func: *PyObject,
    ir_builder: *IrBuilder,
    expected_type: ?TypeInfo,
    comptime_args: []ConstValue,
    alloc: std.mem.Allocator,
) anyerror!TypedOperand {
    const instance_obj = c.PyObject_GetAttrString(func, "value");
    std.debug.assert(instance_obj != null);

    const method_obj = c.PyObject_GetAttrString(func, "attr");
    std.debug.assert(method_obj != null);
    const method_name_raw = c.PyUnicode_AsUTF8(method_obj);
    std.debug.assert(method_name_raw != null);
    const method_name = std.mem.span(method_name_raw);

    var self: ?TypedOperand = null;
    const method = blk: {
        // super().method
        if (std.mem.eql(u8, getPyType(instance_obj), "Call")) {
            const super_func_obj = c.PyObject_GetAttrString(instance_obj, "func");
            std.debug.assert(super_func_obj != null);
            if (std.mem.eql(u8, getPyType(super_func_obj), "Name")) {
                const id_obj = PyObject.GetAttrString(super_func_obj, "id");
                std.debug.assert(id_obj != null);
                const raw_name = c.PyUnicode_AsUTF8(id_obj);
                std.debug.assert(raw_name != null);
                const name = std.mem.span(raw_name);
                if (std.mem.eql(u8, name, "super")) {
                    const super_args = c.PyObject_GetAttrString(instance_obj, "args");
                    std.debug.assert(super_args != null);
                    if (c.PyList_Size(super_args) != 0) {
                        std.debug.print("super must have 0 args but found\n", .{});
                        return error.InvalidSuperCall;
                    }
                    const current_class = ir_builder.current_class orelse {
                        return error.CurrentClassNotSet;
                    };
                    const base_class_id = ir_builder.getClass(current_class).kind.record.base_class orelse {
                        return error.CurrentClassMissingBase;
                    };
                    const base_class = ir_builder.getClassRecord(base_class_id);
                    const method_info = base_class.findMethod(method_name) orelse {
                        return error.CantFindMethod;
                    };
                    if (method_info.is_static) return error.ExpectedInstance;
                    const method = ir_builder.getFunction(method_info.function_id) orelse {
                        return error.CantFindFunction;
                    };
                    // establish self
                    const self_name = ir_builder.currentFunction().params[0].name;
                    const self_id = try ir_builder.getLocal(self_name);
                    const self_value = ir_builder.currentScope().local_values.map.get(self_id) orelse {
                        return error.CantFindSelf;
                    };
                    self = self_value;

                    break :blk method;
                }
            }
        } else if (std.mem.eql(u8, getPyType(instance_obj), "Name")) {
            const id_obj = PyObject.GetAttrString(instance_obj, "id");
            std.debug.assert(id_obj != null);
            const raw_name = c.PyUnicode_AsUTF8(id_obj);
            std.debug.assert(raw_name != null);
            const name = std.mem.span(raw_name);
            if (std.mem.eql(u8, method_name, "__new__")) {
                const t = expected_type orelse return error.TypeNotFound;
                const dst: TypedOperand = .{
                    .operand = ir_builder.nextTemp(),
                    .type = try ir_builder.program.type_store.intern(t, alloc),
                };
                try ir_builder.emit(.{
                    .class_alloc = .{ .dst = dst },
                }, alloc);

                return dst;
            }
            if (ir_builder.findClassRecord(name)) |class| {
                const method_info = class.findMethod(method_name) orelse {
                    diagnostics.report(func, ir_builder.current_file, "cannot find method {s}", .{method_name});
                    return error.DiagnosticReported;
                };
                if (!method_info.is_static) {
                    std.debug.print("{s} is not static\n", .{method_name});
                    return error.ExpectedInstance;
                }
                const method = ir_builder.getFunction(method_info.function_id) orelse {
                    return error.CantFindFunction;
                };
                break :blk method;
            }
        }
        var receiver_expr: ?TypedOperand = try walkExpr(instance_obj, ir_builder, null, alloc);
        const reciever_type = ir_builder.program.type_store.get(receiver_expr.?.type);
        // FIXME: cleanup this code now that it handles fields of type callable now too
        const method = switch (reciever_type) {
            .instance => |inst| module_blk: {
                const class = ir_builder.getClass(inst.class_id);
                if (class.kind.record.findMethod(method_name)) |method_info| {
                    self = receiver_expr.?;
                    receiver_expr = null;
                    break :module_blk ir_builder.getFunction(method_info.function_id) orelse {
                        return error.CantFindFunction;
                    };
                } else if (class.kind.record.findField(method_name)) |field| {
                    const field_type = ir_builder.program.type_store.get(field.type);
                    if (field_type != .callable) {
                        std.debug.print("cant invoke {s}\n", .{method_name});
                        return error.UncallableField;
                    }
                    const dst_type = try class.kind.record.resolveFieldType(field, inst, &ir_builder.program.type_store, alloc);
                    const dst: TypedOperand = .{
                        .operand = ir_builder.nextTemp(),
                        .type = try ir_builder.program.type_store.intern(dst_type, alloc),
                    };
                    const field_index = class.kind.record.findFieldIdx(method_name) orelse return error.CantFindField;
                    try ir_builder.emit(.{ .field_load = .{
                        .dst = dst,
                        .instance = receiver_expr.?,
                        .field_index = field_index,
                    } }, alloc);
                    const callable = dst_type.callable;
                    const return_type = ir_builder.program.type_store.get(callable.returns);
                    const result: ?TypedOperand = if (return_type != .none) .{
                        .operand = ir_builder.nextTemp(),
                        .type = try ir_builder.program.type_store.intern(return_type, alloc),
                    } else null;
                    var arguments: ArrayList(TypedOperand) = .empty;
                    errdefer arguments.deinit(alloc);
                    const args_obj = c.PyObject_GetAttrString(stmt, "args");
                    std.debug.assert(args_obj != null);
                    for (0..@intCast(c.PyList_Size(args_obj))) |i| {
                        const arg_obj = c.PyList_GetItem(args_obj, @intCast(i));
                        std.debug.assert(arg_obj != null);
                        const arg = try walkExpr(arg_obj, ir_builder, null, alloc);
                        try arguments.append(alloc, arg);
                    }
                    try ir_builder.emit(.{
                        .closure_call = .{
                            .dst = result,
                            .callee = dst,
                            .args = try arguments.toOwnedSlice(alloc),
                        },
                    }, alloc);
                    return if (result) |r| r else .{
                        .operand = .unknown,
                        .type = try ir_builder.program.type_store.intern(.any, alloc),
                    };
                }
                diagnostics.report(func, ir_builder.current_file, "cannot find method '{s}'", .{method_name});
                return error.DiagnosticReported;
            },
            .module => |module_id| {
                break :blk ir_builder.getModuleFunction(module_id, method_name) orelse {
                    return error.CantFindFunction;
                };
            },
            else => {
                const actual = try reciever_type.toDisplayName(&ir_builder.program, alloc);
                defer alloc.free(actual);
                diagnostics.report(func, ir_builder.current_file, "cannot call method '{s}' on type '{s}'", .{ method_name, actual });
                return error.DiagnosticReported;
            },
        };
        break :blk method;
    };

    var arguments: ArrayList(TypedOperand) = .empty;
    errdefer arguments.deinit(alloc);

    var bindings: TypeBindings = .init(alloc);
    defer bindings.deinit(alloc);
    // instance expression, <remaining args>
    if (self) |value| {
        try ir_builder.program.type_store.unify(method.params[0].type, value.type, &bindings, alloc);
        try arguments.append(alloc, value);
    }
    const args_obj = c.PyObject_GetAttrString(stmt, "args");
    const count: usize = @intCast(c.PyList_Size(args_obj));
    if (method.kind != .gpu_kernel) {
        // removes self
        const params = method.params[arguments.items.len..];
        const max = params.len;
        var min = max;
        for (params) |param| {
            if (param.default != null) min -= 1;
        }
        if (min == max and count != min) {
            diagnostics.report(func, ir_builder.current_file, "method '{s}' expected {d} arguments, got {d}", .{ method_name, min, count });
            return error.DiagnosticReported;
        } else if (count < min or count > max) {
            diagnostics.report(func, ir_builder.current_file, "method '{s}' expected {d} to {d} arguments, got {d}", .{ method_name, min, max, count });
            return error.DiagnosticReported;
        }
    }
    std.debug.assert(args_obj != null);
    for (0..@intCast(c.PyList_Size(args_obj))) |i| {
        const arg_obj = c.PyList_GetItem(args_obj, @intCast(i));
        std.debug.assert(arg_obj != null);
        const expected = try expectedArgumentType(method, arguments.items.len, &bindings, &ir_builder.program.type_store, alloc);
        const arg = try walkExpr(arg_obj, ir_builder, expected, alloc);
        try arguments.append(alloc, arg);
    }

    const return_type = try resolveCallReturnType(method, arguments.items, comptime_args, &ir_builder.program, alloc);
    return emitResolvedCall(method, &arguments, comptime_args, ir_builder, return_type, alloc);
}

// Subscript(value=Name(id='MiniTorch', ctx=Load()), slice=Name(id='int', ctx=Load()), ctx=Load())
fn walkGenericCall(stmt: *PyObject, func: *PyObject, ir_builder: *IrBuilder, expected_type: ?TypeInfo, alloc: std.mem.Allocator) anyerror!TypedOperand {
    const value = PyObject.GetAttrString(func, "value");
    std.debug.assert(value != null);

    const slice_obj = PyObject.GetAttrString(func, "slice");
    std.debug.assert(slice_obj != null);

    const comptime_args = try parseComptimeArgs(slice_obj, ir_builder, alloc);
    defer alloc.free(comptime_args);

    if (std.mem.eql(u8, getPyType(value), "Attribute")) {
        return walkMethodCall(stmt, value, ir_builder, expected_type, comptime_args, alloc);
    }

    if (!std.mem.eql(u8, getPyType(value), "Name")) {
        return error.UnsupportedGenericCall;
    }
    const name_obj = PyObject.GetAttrString(value, "id");
    std.debug.assert(name_obj != null);
    const raw_name = PyObject.PyUnicode_AsUTF8(name_obj);
    std.debug.assert(raw_name != null);
    const name = std.mem.span(raw_name);

    const class = ir_builder.findClass(name) orelse {
        return try walkNamedCall(stmt, value, ir_builder, expected_type, comptime_args, alloc);
    };

    if (comptime_args.len != class.kind.record.comptime_params.len) {
        diagnostics.report(stmt, ir_builder.current_file, "cannot '{s}' expected comptime {d} args, got {d}", .{ name, comptime_args.len, class.kind.record.comptime_params.len });
        return error.DiagnosticReported;
    }

    const method = class.kind.record.findMethod("__init__") orelse {
        diagnostics.report(stmt, ir_builder.current_file, "class '{s}' has no __init__ method", .{name});
        return error.DiagnosticReported;
    };

    const args_list = c.PyObject_GetAttrString(stmt, "args");
    std.debug.assert(args_list != null);
    const init = ir_builder.getFunction(method.function_id) orelse return error.CantFindInit;

    var bindings: TypeBindings = .init(alloc);
    defer bindings.deinit(alloc);
    for (class.kind.record.comptime_params, comptime_args) |param, value_arg| {
        try bindings.put(param.id, value_arg);
    }

    var arguments: ArrayList(TypedOperand) = .empty;
    errdefer arguments.deinit(alloc);
    const count: usize = @intCast(c.PyList_Size(args_list));
    if (count + 1 > init.params.len) {
        diagnostics.report(stmt, ir_builder.current_file, "constructor '{s}' expected at most {d} args but got {d}", .{ name, init.params.len -| 1, count });
        return error.DiagnosticReported;
    }
    for (0..count) |i| {
        const arg_obj = c.PyList_GetItem(args_list, @intCast(i));
        std.debug.assert(arg_obj != null);
        const id = try ir_builder.program.type_store.substitute(init.params[i + 1].type, &bindings, alloc);
        const arg = try walkExpr(arg_obj, ir_builder, ir_builder.program.type_store.get(id), alloc);
        try arguments.append(alloc, arg);
    }

    const dst: TypedOperand = .{
        .operand = ir_builder.nextTemp(),
        .type = try ir_builder.program.type_store.intern(.{ .instance = .{
            .class_id = class.id,
            .args = comptime_args,
        } }, alloc),
    };

    try ir_builder.emit(.{ .class_init = .{
        .dst = dst,
        .args = try arguments.toOwnedSlice(alloc),
        .class_id = class.id,
    } }, alloc);

    return dst;
}

// If(test=Compare(...), body=[...], orelse=[...])
pub fn walkIf(stmt: *PyObject, ir_builder: *IrBuilder, alloc: std.mem.Allocator) anyerror!void {
    var before_values = try ir_builder.currentScope().local_values.clone(alloc);
    defer before_values.deinit();

    const test_ = c.PyObject_GetAttrString(stmt, "test");
    const body = c.PyObject_GetAttrString(stmt, "body");
    const orelse_ = c.PyObject_GetAttrString(stmt, "orelse");

    const then_block = try ir_builder.newBlock(alloc);
    const else_block = try ir_builder.newBlock(alloc);
    const merge_block = try ir_builder.newBlock(alloc);

    const condition = try walkExpr(test_, ir_builder, null, alloc);
    try ir_builder.emit(.{ .lir = .{ .branch = .{
        .condition = condition,
        .then_block = then_block,
        .else_block = else_block,
    } } }, alloc);
    try ir_builder.addSuccessor(ir_builder.current_block, then_block, alloc);
    try ir_builder.addSuccessor(ir_builder.current_block, else_block, alloc);

    // then block
    ir_builder.setCurrentBlock(then_block);
    // restore in case condition set variables
    try ir_builder.currentScope().restoreLocalValues(&before_values);
    const then_termiantes_early = try walkStmtList(body, ir_builder, alloc);
    const then_exit_block = ir_builder.current_block;
    // save then locals
    var then_values = try ir_builder.currentScope().local_values.clone(alloc);
    defer then_values.deinit();
    if (!then_termiantes_early) {
        try ir_builder.emit(.{ .lir = .{
            .jump = .{ .target = merge_block },
        } }, alloc);
        try ir_builder.addSuccessor(then_exit_block, merge_block, alloc);
    }

    // else block
    ir_builder.setCurrentBlock(else_block);
    // restore in case condition set variables
    try ir_builder.currentScope().restoreLocalValues(&before_values);
    const else_terminates_early = try walkStmtList(orelse_, ir_builder, alloc);
    // save else locals
    const else_exit_block = ir_builder.current_block;
    var else_values = try ir_builder.currentScope().local_values.clone(alloc);
    defer else_values.deinit();
    if (!else_terminates_early) {
        try ir_builder.emit(.{ .lir = .{
            .jump = .{ .target = merge_block },
        } }, alloc);
        try ir_builder.addSuccessor(else_exit_block, merge_block, alloc);
    }

    ir_builder.setCurrentBlock(merge_block);
    // early return so skip then_values
    if (then_termiantes_early and !else_terminates_early) {
        try ir_builder.currentScope().restoreLocalValues(&else_values);
        return;
    }
    // early return so skip else_values
    if (!then_termiantes_early and else_terminates_early) {
        try ir_builder.currentScope().restoreLocalValues(&then_values);
        return;
    }

    // merge using phis
    ir_builder.currentScope().local_values.clear();

    var all_locals: std.AutoHashMap(LocalId, void) = .init(alloc);
    defer all_locals.deinit();

    var before_it = before_values.map.keyIterator();
    while (before_it.next()) |val| {
        try all_locals.put(val.*, {});
    }

    var then_it = then_values.map.keyIterator();
    while (then_it.next()) |val| {
        try all_locals.put(val.*, {});
    }

    var else_it = else_values.map.keyIterator();
    while (else_it.next()) |val| {
        try all_locals.put(val.*, {});
    }

    var it = all_locals.keyIterator();
    while (it.next()) |local| {
        const before_value = before_values.map.get(local.*);
        const then_value = then_values.map.get(local.*) orelse before_value;
        const else_value = else_values.map.get(local.*) orelse before_value;

        const has_before = before_value != null;
        const has_then = then_value != null;
        const has_else = else_value != null;
        // variable isn't touch so no need to use a phi
        if (has_then and has_else and then_value.?.equal(else_value.?)) {
            try ir_builder.currentScope().local_values.map.put(local.*, before_value.?);
        }
        // emit a phi
        else if (has_then and has_else) {
            const dst = ir_builder.nextTemp();
            const inputs = try alloc.dupe(PhiInput, &.{
                .{ .pred = then_exit_block, .value = then_value.? },
                .{ .pred = else_exit_block, .value = else_value.? },
            });

            const typed_dst: TypedOperand = .{
                .operand = dst,
                .type = then_value.?.type,
            };
            try ir_builder.emit(.{
                .phi = .{ .dst = typed_dst, .inputs = inputs },
            }, alloc);
            try ir_builder.currentScope().local_values.map.put(local.*, typed_dst);
        } else if (!has_before and ((has_then and !has_else) or (!has_then and has_else))) {
            continue;
        } else {
            return error.NotImplemented;
        }
    }
}

//              ------------
//              |          |
//              v          |
// entry -> condition -> body
//              |
//              v
//             exit
// While(test=Compare(...), body=[...], orelse=[...])
pub fn walkWhile(stmt: *PyObject, ir_builder: *IrBuilder, alloc: std.mem.Allocator) anyerror!void {
    const test_ = c.PyObject_GetAttrString(stmt, "test");
    const body = c.PyObject_GetAttrString(stmt, "body");
    const orelse_ = c.PyObject_GetAttrString(stmt, "orelse");
    std.debug.assert(test_ != null);
    std.debug.assert(body != null);
    std.debug.assert(orelse_ != null);

    const callback = struct {
        fn loop(input_body: LoopBody, carries: []LoopCarry, ir_builder_: *IrBuilder, alloc_: std.mem.Allocator) anyerror!void {
            _ = carries;
            const body_ = switch (input_body) {
                .stmt_list => |sl| sl,
                else => return error.BadState,
            };
            _ = try walkStmtList(body_, ir_builder_, alloc_);
        }
    };

    try walkLoop(ir_builder, .{ .expr = test_ }, .{ .stmt_list = body }, &.{}, callback.loop, orelse_, alloc);
}

// arr = [...] # range
// len = len(arr)
// index0 = 0
//
// condition:
//   index = phi(entry: index0, body: index_next)
//   keep_going = (index < len)
//   branch keep_going body exit
//
// body:
//   value = arr[index]
//   body
//   index_next = index + 1
//   jump condition
//
// exit:
pub fn walkFor(stmt: *PyObject, ir_builder: *IrBuilder, alloc: std.mem.Allocator) anyerror!void {
    const target = c.PyObject_GetAttrString(stmt, "target");
    std.debug.assert(target != null);
    const target_name_obj = c.PyObject_GetAttrString(target, "id");
    std.debug.assert(target_name_obj != null);
    const target_name_raw = c.PyUnicode_AsUTF8(target_name_obj);
    std.debug.assert(target_name_raw != null);
    const target_name = std.mem.span(target_name_raw);

    const iter = c.PyObject_GetAttrString(stmt, "iter");
    std.debug.assert(iter != null);

    const expr = try walkExpr(iter, ir_builder, null, alloc);
    const expr_type = ir_builder.program.type_store.get(expr.type);
    std.debug.assert(expr_type.isIterable(ir_builder.program.type_store) or expr_type == .instance);

    const index0_type: TypeInfo = switch (expr_type) {
        .array, .instance => .i64,
        else => expr_type.getElementType(ir_builder.program.type_store),
    };
    const index0: TypedOperand = .{
        .operand = ir_builder.nextTemp(),
        .type = try ir_builder.program.type_store.intern(index0_type, alloc),
    };
    const zero: ConstValue = switch (index0_type) {
        .i64 => .{ .i64 = 0 },
        .i32 => .{ .i32 = 0 },
        else => |e| {
            std.debug.print("range called on {s}\n", .{@tagName(e)});
            return error.InvalidRange;
        },
    };
    try ir_builder.emit(.{ .lir = .{ .move = .{
        .dst = index0,
        .src = .{ .constant = zero },
    } } }, alloc);

    const callback = struct {
        fn loop(input_body_: LoopBody, carries: []LoopCarry, ir_builder_: *IrBuilder, alloc_: std.mem.Allocator) anyerror!void {
            const body_ = switch (input_body_) {
                .for_loop => |fl| fl,
                else => return error.BadState,
            };
            // value = arr[index]
            const index = carries[0].current;
            const value = ir_builder_.nextTemp();
            const iterable = if (body_.iterator_local) |local|
                ir_builder_.currentScope().local_values.map.get(local) orelse return error.NotFound
            else
                body_.iterator;
            const iterable_type = ir_builder_.program.type_store.get(iterable.type);
            var dst: ?TypedOperand = null;
            switch (iterable_type) {
                .tuple => {
                    std.debug.print("tuple\n", .{});
                    dst = .{
                        .operand = value,
                        .type = try ir_builder_.program.type_store.intern(.any, alloc_),
                    };
                    try ir_builder_.emit(.{ .subscript = .{
                        .dst = dst.?,
                        .src = iterable,
                        .index = index,
                    } }, alloc_);
                },
                .array => {
                    const elem_type = iterable_type.getElementType(ir_builder_.program.type_store);
                    dst = .{
                        .operand = value,
                        .type = try ir_builder_.program.type_store.intern(elem_type, alloc_),
                    };
                    try ir_builder_.emit(.{ .subscript = .{
                        .dst = dst.?,
                        .src = iterable,
                        .index = index,
                    } }, alloc_);
                },
                .iterable => {
                    std.debug.print("iterable\n", .{});
                    dst = .{
                        .operand = value,
                        .type = try ir_builder_.program.type_store.intern(.any, alloc_),
                    };
                    try ir_builder_.emit(.{ .subscript = .{
                        .dst = dst.?,
                        .src = iterable,
                        .index = index,
                    } }, alloc_);
                },
                .lazy => {
                    const elem_type = iterable_type.getElementType(ir_builder_.program.type_store);
                    dst = .{
                        .operand = value,
                        .type = try ir_builder_.program.type_store.intern(elem_type, alloc_),
                    };
                    try ir_builder_.emit(.{ .subscript = .{
                        .dst = dst.?,
                        .src = iterable,
                        .index = index,
                    } }, alloc_);
                },
                .instance => |instance| {
                    const class = ir_builder_.getClassRecord(instance.class_id);
                    const method = class.findMethod("__getitem__") orelse {
                        return error.CantFindGetItem;
                    };
                    const function = ir_builder_.getFunction(method.function_id) orelse {
                        return error.CantFindFunction;
                    };
                    const args = try alloc_.alloc(TypedOperand, 2);
                    // self
                    args[0] = iterable;
                    args[1] = index;

                    var bindings: TypeBindings = .init(alloc_);
                    defer bindings.deinit(alloc_);
                    const dst_type: TypeId = try bindings.inferReturnType(&ir_builder_.program, function, args, alloc_);

                    dst = .{
                        .operand = value,
                        .type = dst_type,
                    };
                    try ir_builder_.emit(.{ .lir = .{ .function_call = .{
                        .dst = dst.?,
                        .callee = .{ .direct = try alloc_.dupe(u8, method.function_label) },
                        .args = args,
                    } } }, alloc_);
                },
                else => return error.CantIndexInto,
            }

            const dst_type = ir_builder_.program.type_store.get(dst.?.type);
            const local = try ir_builder_.currentScope().getOrCreateLocal(
                body_.condition_var_name,
                dst_type,
                &ir_builder_.program.type_store,
                alloc_,
            );
            try ir_builder_.currentScope().local_values.map.put(local, dst.?);
            try ir_builder_.emit(.{ .lir = .{ .store_local = .{
                .local = .{
                    .id = local,
                    .name = try alloc_.dupe(u8, body_.condition_var_name),
                    .type = dst.?.type,
                },
                .src = dst.?,
            } } }, alloc_);

            _ = try walkStmtList(body_.stmt_list, ir_builder_, alloc_);
            // index += 1
            const one: TypedOperand = .{
                .operand = ir_builder_.nextTemp(),
                .type = index.type,
            };
            const one_type = ir_builder_.program.type_store.get(one.type);
            const one_value: ConstValue = switch (one_type) {
                .i64 => .{ .i64 = 1 },
                .i32 => .{ .i32 = 1 },
                else => return error.InvalidRange,
            };
            try ir_builder_.emit(.{ .lir = .{ .move = .{
                .dst = one,
                .src = .{ .constant = one_value },
            } } }, alloc_);

            const index_next: TypedOperand = .{
                .operand = ir_builder_.nextTemp(),
                .type = index.type,
            };
            try ir_builder_.emit(.{ .lir = .{ .binop = .{
                .dst = index_next,
                .lhs = index,
                .op = .{ .bop = .add },
                .rhs = one,
            } } }, alloc_);
            carries[0].next = index_next;
        }
    };

    const body = c.PyObject_GetAttrString(stmt, "body");
    var carries: ArrayList(LoopCarry) = .empty;
    defer carries.deinit(alloc);
    try carries.append(alloc, .{
        .initial = index0,
        .current = undefined,
        .next = null,
        .inputs = undefined,
    });

    const len_temp: TypedOperand = .{
        .operand = ir_builder.nextTemp(),
        .type = index0.type,
    };

    try ir_builder.emit(.{ .len = .{
        .dst = len_temp,
        .src = expr,
    } }, alloc);

    // set for j in jj where type(jj) == array
    const iterator_local: ?LocalId = if (getExprKind(iter) == .Name) blk: {
        const id_obj = c.PyObject_GetAttrString(iter, "id");
        std.debug.assert(id_obj != null);

        const id = c.PyUnicode_AsUTF8(id_obj);
        std.debug.assert(id != null);

        break :blk try ir_builder.currentScope().getOrCreateLocal(std.mem.span(id), null, &ir_builder.program.type_store, alloc);
    } else null;

    try walkLoop(
        ir_builder,
        .{ .operand_compare = .{
            .carry_index = 0,
            .cmp = .lt,
            .rhs = len_temp,
        } },
        .{ .for_loop = .{
            .stmt_list = body,
            .condition_var_name = target_name,
            .iterator = expr,
            .iterator_local = iterator_local,
        } },
        carries.items,
        callback.loop,
        null,
        alloc,
    );
}

// module declares the function
fn walkFuncDef(stmt: *PyObject, ir_builder: *IrBuilder, class_id: ?ClassId, alloc: std.mem.Allocator) anyerror!void {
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

    // append class name onto its methods
    const definition_name = if (class_id) |id| blk: {
        const class = ir_builder.getClass(id);
        const name = try std.fmt.allocPrint(alloc, "{s}__{s}", .{ class.name, func_name });
        break :blk name;
    } else func_name;
    defer if (class_id != null) alloc.free(definition_name);

    // save function state
    const declared = ir_builder.getModuleFunction(ir_builder.current_module_id, definition_name) orelse {
        std.debug.print("cant find function {s}\n", .{definition_name});
        return error.FunctionNotDeclared;
    };
    const scope_id = try ir_builder.createScope(ir_builder.current_scope, alloc);
    const function_context = ir_builder.enterFunction(declared.id - 1, scope_id);
    // restore function state when exiting
    defer ir_builder.leaveFunction(function_context);

    // load function params
    const function = ir_builder.currentFunction();
    for (function.params, 0..) |param, i| {
        const value: TypedOperand = .{
            .operand = ir_builder.nextTemp(),
            .type = param.type,
        };

        try ir_builder.emit(.{ .function_param = .{
            .label = try alloc.dupe(u8, function.label),
            .dst = value,
            .name = try alloc.dupe(u8, param.name),
            .index = i,
        } }, alloc);

        const param_type = ir_builder.program.type_store.get(param.type);
        const local = try ir_builder.currentScope().getOrCreateLocal(
            param.name,
            param_type,
            &ir_builder.program.type_store,
            alloc,
        );
        try ir_builder.currentScope().local_values.map.put(local, value);
    }

    const body = c.PyObject_GetAttrString(stmt, "body");
    std.debug.assert(body != null);
    _ = try walkStmtList(body, ir_builder, alloc);

    // append return if we are missing one
    const block = ir_builder.currentBlock();
    const termianted = block.instructions.items.len > 0 and switch (block.instructions.items[block.instructions.items.len - 1]) {
        .lir => |lir| switch (lir) {
            .function_return => true,
            .jump, .branch => true,
            else => false,
        },
        else => false,
    };
    if (!termianted and ir_builder.program.type_store.get(function.return_type) == .none) {
        try ir_builder.emit(.{ .lir = .{ .function_return = .{ .value = null } } }, alloc);
    }
}

fn emitResolvedCall(
    function: *const Function,
    arguments: *ArrayList(TypedOperand),
    comptime_args: []const ConstValue,
    ir_builder: *IrBuilder,
    return_typeid: TypeId,
    alloc: std.mem.Allocator,
) !TypedOperand {
    if (function.kind == .gpu_kernel) {
        const count = arguments.items.len;
        const work_item_index = function.params.len;
        if (count != work_item_index + 1 and count != work_item_index + 2) {
            return error.InvalidGpuLaunchArgs;
        }
        const work_items = arguments.items[work_item_index];
        const workgroup_size = if (count == work_item_index + 2)
            arguments.items[work_item_index + 1]
        else
            null;
        arguments.items.len = work_item_index;

        const gpu_args = try arguments.toOwnedSlice(alloc);
        try ir_builder.emit(.{
            .gpu_launch = .{
                .kernel = try alloc.dupe(u8, function.label),
                .args = gpu_args,
                .work_items = work_items,
                .workgroup_size = workgroup_size,
                .sync = function.flags.gpu_sync,
            },
        }, alloc);
        return .{
            .operand = .unknown,
            .type = try ir_builder.program.type_store.intern(.none, alloc),
        };
    }
    var bindings: TypeBindings = .init(alloc);
    defer bindings.deinit(alloc);

    if (comptime_args.len != 0) {
        for (function.comptime_params, comptime_args) |param, constant| {
            try bindings.put(param.id, constant);
        }
    }

    const return_type = ir_builder.program.type_store.get(return_typeid);
    return emitDirectCall(
        function.label,
        if (return_type == .none) null else return_type,
        arguments,
        comptime_args,
        ir_builder,
        alloc,
    );
}

fn emitDirectCall(
    label: []const u8,
    return_type: ?TypeInfo,
    arguments: *ArrayList(TypedOperand),
    comptime_args: []const ConstValue,
    ir_builder: *IrBuilder,
    alloc: std.mem.Allocator,
) !TypedOperand {
    const maybe_dst: ?TypedOperand = if (return_type) |t|
        .{
            .operand = ir_builder.nextTemp(),
            .type = try ir_builder.program.type_store.intern(t, alloc),
        }
    else
        null;
    try ir_builder.emit(.{ .lir = .{ .function_call = .{
        .callee = .{ .direct = try alloc.dupe(u8, label) },
        .dst = maybe_dst,
        .args = try arguments.toOwnedSlice(alloc),
        .comptime_args = try alloc.dupe(ConstValue, comptime_args),
    } } }, alloc);

    if (maybe_dst) |dst| return dst;
    return .{
        .operand = .unknown,
        .type = try ir_builder.program.type_store.intern(.none, alloc),
    };
}

// Return(value=BinOp(left=Name(id='x', ctx=Load()), op=Add(), right=Name(id='y', ctx=Load())))
// Return()
fn walkReturn(stmt: *PyObject, ir_builder: *IrBuilder, alloc: std.mem.Allocator) !void {
    const value = c.PyObject_GetAttrString(stmt, "value");
    std.debug.assert(value != null);

    const expected_type_id = ir_builder.currentFunction().return_type;
    const expected_type = ir_builder.program.type_store.get(expected_type_id);

    const return_top = if (value == c.Py_None())
        null
    else
        try walkExpr(value, ir_builder, expected_type, alloc);

    try ir_builder.emit(.{ .lir = .{ .function_return = .{
        .value = return_top,
    } } }, alloc);
}

fn wrapString(array: TypedOperand, ir_builder: *IrBuilder, alloc: std.mem.Allocator) anyerror!TypedOperand {
    const class = ir_builder.findClass("str") orelse {
        return error.CantFindStr;
    };
    const string: TypedOperand = .{
        .operand = ir_builder.nextTemp(),
        .type = try ir_builder.program.type_store.intern(.{ .instance = .{
            .class_id = class.id,
            .args = try alloc.alloc(ConstValue, 0),
        } }, alloc),
    };

    const args = try alloc.alloc(TypedOperand, 1);
    args[0] = array;

    try ir_builder.emit(.{ .class_init = .{
        .dst = string,
        .class_id = class.id,
        .args = args,
    } }, alloc);
    return string;
}

fn getBinOp(expr: *PyObject) !BinOp {
    const op_obj = c.PyObject_GetAttrString(expr, "op");
    std.debug.assert(op_obj != null);
    const name = getPyType(op_obj);

    if (std.mem.eql(u8, name, "Add")) return .add;
    if (std.mem.eql(u8, name, "Sub")) return .sub;
    if (std.mem.eql(u8, name, "Mult")) return .mul;
    if (std.mem.eql(u8, name, "Div")) return .div;
    if (std.mem.eql(u8, name, "FloorDiv")) return .floor_div;
    if (std.mem.eql(u8, name, "Mod")) return .mod;
    if (std.mem.eql(u8, name, "LShift")) return .lshift;
    if (std.mem.eql(u8, name, "RShift")) return .rshift;
    if (std.mem.eql(u8, name, "MatMult")) return .matmul;
    if (std.mem.eql(u8, name, "Pow")) return .pow;

    std.debug.panic("unsupported binop: {s}", .{name});
    return error.NotFound;
}

fn getUnaryOp(expr: *PyObject) !UnaryOp {
    const op_obj = c.PyObject_GetAttrString(expr, "op");
    std.debug.assert(op_obj != null);
    const name = getPyType(op_obj);

    if (std.mem.eql(u8, name, "USub")) return .neg;
    if (std.mem.eql(u8, name, "Not")) return .logical_not;

    std.debug.panic("unsupported unaryop: {s}", .{name});
    return error.NotFound;
}

fn getCompareOp(expr: *PyObject) !CmpOp {
    const ops = c.PyObject_GetAttrString(expr, "ops");
    std.debug.assert(ops != null);
    const ops_obj = c.PyList_GetItem(ops, 0);
    std.debug.assert(ops_obj != null);

    const name = getPyType(ops_obj);

    if (std.mem.eql(u8, name, "Eq")) return .eq;
    if (std.mem.eql(u8, name, "Is")) return .is;
    if (std.mem.eql(u8, name, "In")) return .contains;
    if (std.mem.eql(u8, name, "NotIn")) return .not_contains;
    if (std.mem.eql(u8, name, "NotEq")) return .neq;
    if (std.mem.eql(u8, name, "IsNot")) return .is_not;
    if (std.mem.eql(u8, name, "Lt")) return .lt;
    if (std.mem.eql(u8, name, "LtE")) return .lte;
    if (std.mem.eql(u8, name, "Gt")) return .gt;
    if (std.mem.eql(u8, name, "GtE")) return .gte;

    std.debug.panic("unsupported compare op: {s}", .{name});
    return error.NotFound;
}

fn getExprKind(stmt: *PyObject) ExprKind {
    const name = getPyType(stmt);
    if (std.mem.eql(u8, name, "BinOp")) return .BinOp;
    if (std.mem.eql(u8, name, "Compare")) return .Compare;
    if (std.mem.eql(u8, name, "UnaryOp")) return .UnaryOp;
    if (std.mem.eql(u8, name, "Constant")) return .Constant;
    if (std.mem.eql(u8, name, "Name")) return .Name;
    if (std.mem.eql(u8, name, "Call")) return .Call;
    if (std.mem.eql(u8, name, "List")) return .List;
    if (std.mem.eql(u8, name, "Tuple")) return .Tuple;
    if (std.mem.eql(u8, name, "Subscript")) return .Subscript;
    if (std.mem.eql(u8, name, "IfExp")) return .IfExp;
    if (std.mem.eql(u8, name, "Attribute")) return .Attribute;
    if (std.mem.eql(u8, name, "BoolOp")) return .BoolOp;
    if (std.mem.eql(u8, name, "JoinedStr")) return .FString;
    if (std.mem.eql(u8, name, "Lambda")) return .Lambda;
    if (std.mem.eql(u8, name, "Dict")) return .Dict;
    return .Unknown;
}

fn getBuiltinCall(name: []const u8) ?BuiltinCall {
    if (std.mem.eql(u8, name, "range")) return .Range;
    if (std.mem.eql(u8, name, "print")) return .Print;
    if (std.mem.eql(u8, name, "write")) return .Write;
    if (std.mem.eql(u8, name, "openat")) return .OpenAt;
    if (std.mem.eql(u8, name, "read")) return .Read;
    if (std.mem.eql(u8, name, "close")) return .Close;
    if (std.mem.eql(u8, name, "lseek")) return .LSeek;
    if (std.mem.eql(u8, name, "len")) return .Len;
    if (std.mem.eql(u8, name, "int")) return .Int;
    if (std.mem.eql(u8, name, "i32")) return .I32;
    if (std.mem.eql(u8, name, "float")) return .Float;
    if (std.mem.eql(u8, name, "f32")) return .F32;
    if (std.mem.eql(u8, name, "f16")) return .F16;
    if (std.mem.eql(u8, name, "bf16")) return .BF16;
    if (std.mem.eql(u8, name, "char")) return .Char;
    if (std.mem.eql(u8, name, "global_id")) return .GlobalIdx;
    if (std.mem.eql(u8, name, "local_id")) return .LocalIdx;
    if (std.mem.eql(u8, name, "max")) return .Max;
    if (std.mem.eql(u8, name, "exp")) return .Exp;
    if (std.mem.eql(u8, name, "exp2")) return .Exp2;
    if (std.mem.eql(u8, name, "log")) return .Log;
    if (std.mem.eql(u8, name, "cos")) return .Cos;
    if (std.mem.eql(u8, name, "sqrt")) return .Sqrt;
    if (std.mem.eql(u8, name, "rand")) return .Rand;
    if (std.mem.eql(u8, name, "srand")) return .SRand;
    if (std.mem.eql(u8, name, "type")) return .Type;
    if (std.mem.eql(u8, name, "hash")) return .Hash;
    if (std.mem.eql(u8, name, "array_empty")) return .ArrayEmpty;
    if (std.mem.eql(u8, name, "lds_alloc")) return .WorkgroupAlloc;
    if (std.mem.eql(u8, name, "workgroup_barrier")) return .WorkgroupBarrier;
    if (std.mem.eql(u8, name, "gpu_wait")) return .GpuWait;
    if (std.mem.eql(u8, name, "cast")) return .Cast;
    if (std.mem.eql(u8, name, "sizeof")) return .SizeOf;
    if (std.mem.eql(u8, name, "atoi")) return .Atoi;
    return null;
}

fn getBoolOp(name: []const u8) !BoolOp {
    if (std.mem.eql(u8, name, "And")) return .And;
    if (std.mem.eql(u8, name, "Or")) return .Or;
    std.debug.print("cant handle bool op {s}\n", .{name});
    return error.UnsupportedBoolOp;
}

test "while loop" {
    c.Py_Initialize();
    defer _ = c.Py_FinalizeEx();

    const alloc = std.testing.allocator;
    const code: [*:0]const u8 =
        \\x = 0
        \\while x < 3:
        \\  x = x + 1
    ;

    const ast_module = c.PyImport_ImportModule("ast");
    const parse_fn = c.PyObject_GetAttrString(ast_module, "parse");
    const tree = c.PyObject_CallFunction(parse_fn, "s", code);
    std.debug.assert(tree != null);

    var ir_builder: IrBuilder = try .init(.user, 0, "__init__", alloc);
    defer ir_builder.deinit(alloc);
    errdefer ir_builder.program.deinit(alloc);
    try walkAstIntoBuilder(tree, &ir_builder, alloc);
    var program = ir_builder.program;
    defer program.deinit(alloc);

    try std.testing.expectEqual(@as(usize, 4), program.main.blocks.items.len);

    const entry = program.main.blocks.items[0].instructions.items;
    const condition = program.main.blocks.items[1].instructions.items;
    const body = program.main.blocks.items[2].instructions.items;
    const exit = program.main.blocks.items[3].instructions.items;

    try std.testing.expectEqualDeep(
        Instruction{ .lir = .{ .move = .{
            .dst = .{ .operand = .{ .temp = .{ .id = 0, .function_id = 0 } }, .type = .i64 },
            .src = .{ .constant = .{ .i64 = 0 } },
        } } },
        entry[0],
    );
    try std.testing.expectEqualDeep(
        Instruction{
            .lir = .{ .store_local = .{ .local = .{
                .id = 0,
                .name = "x",
                .type = .i64,
            }, .src = .{
                .operand = .{ .temp = .{ .id = 0, .function_id = 0 } },
                .type = .i64,
            } } },
        },
        entry[1],
    );
    try std.testing.expectEqualDeep(
        Instruction{ .lir = .{ .jump = .{ .target = 1 } } },
        entry[2],
    );

    switch (condition[0]) {
        .phi => {
            // temp1 = phi(entry: temp0, body: temp4)
        },
        else => return error.ExpectedPhi,
    }

    try std.testing.expectEqual(.lir, std.meta.activeTag(body[1]));
    switch (body[1].lir) {
        .binop => {},
        else => return error.ExpectedBinOp,
    }

    try std.testing.expectEqual(@as(usize, 0), exit.len);
}
