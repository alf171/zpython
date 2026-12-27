const std = @import("std");
const ArrayList = @import("std").ArrayList;
const debugPrint = std.debug.print;
const LocalInfo = @import("ir.zig").LocalInfo;
const Operand = @import("alloc.zig").Operand;
const ConstValue = @import("ir.zig").ConstValue;
const BinOp = @import("ir.zig").BinOp;
const BlockId = @import("ir.zig").BlockId;
const ClassId = @import("class.zig").ClassId;
const LocalId = @import("ir.zig").LocalId;
const CmpOp = @import("ir.zig").CmpOp;
const UnaryOp = @import("ir.zig").UnaryOp;
const SeenValue = @import("ir.zig").SeenValue;
const SeenValuePtr = @import("ir.zig").SeenValuePtr;
const ValueRef = @import("ir.zig").ValueRef;
const TypedOperand = @import("alloc.zig").TypedOperand;
const TypeInfo = @import("types.zig").TypeInfo;
const TypeVarId = @import("types.zig").TypeVarId;
const TypeBindings = @import("types.zig").TypeBindings;
const TypeStore = @import("types.zig").TypeStore;
const LirInstruction = @import("lir.zig").Instruction;

pub const PhiInput = struct {
    pred: BlockId,
    value: TypedOperand,

    pub fn clone(self: *@This()) !@This() {
        return .{
            .pred = self.pred,
            .value = self.value,
        };
    }
};

pub const Copy = struct { dst: TypedOperand, src: Operand };

pub const LoopPhi = struct {
    local: LocalId,
    phi_inputs: []PhiInput,
    dst: TypedOperand,
};

pub const SubscriptStore = struct {
    target: TypedOperand,
    index: TypedOperand,
    src: ValueRef,
};

/// TODO: move print, write, hash into here
///
/// ops with defered resolution
pub const Intrinsic = enum {
    exp,
    exp2,
    log,
    cos,
    rand,
    srand,
    atoi,

    pub fn libSymbol(self: @This(), t: ?TypeInfo) !?[]const u8 {
        return switch (self) {
            // libm
            .exp => switch (t.?) {
                .f64 => "exp",
                .f32 => "expf",
                else => return error.InvalidExp,
            },
            .exp2 => switch (t.?) {
                .f64 => "exp2",
                .f32 => "exp2f",
                else => return error.InvalidExp2,
            },
            .log => switch (t.?) {
                .f64 => "log",
                .f32 => "logf",
                else => return error.InvalidLog,
            },
            .cos => switch (t.?) {
                .f64 => "cos",
                .f32 => "cosf",
                else => return error.InvalidCos,
            },
            .rand => "rand",
            .srand => "srand",
            .atoi => "atoi",
        };
    }
};

pub const Instruction = union(enum) {
    print: struct {
        src: TypedOperand,
        end: ?TypedOperand,
    },
    hash: struct {
        dst: TypedOperand,
        src: TypedOperand,
    },
    len: struct {
        dst: TypedOperand,
        src: TypedOperand,
    },
    range: struct {
        dst: TypedOperand,
        start: TypedOperand,
        end: TypedOperand,
    },
    phi: struct {
        dst: TypedOperand,
        inputs: []PhiInput,
    },
    parallel_copy: struct {
        copies: []Copy,
    },
    function_param: struct {
        label: []const u8,
        dst: TypedOperand,
        name: []const u8,
        index: usize,
    },
    // similar to `load_local` but for captures
    load_capture: struct {
        dst: TypedOperand,
        env: TypedOperand,
        index: usize,
    },
    // similar to `function_ref` but accepts a capture
    closure_create: struct {
        dst: TypedOperand,
        // `module_name`__`function_name`
        label: []const u8,
        captures: []TypedOperand,
    },
    closure_call: struct {
        dst: ?TypedOperand,
        // closure in a lambda
        callee: TypedOperand,
        args: []TypedOperand,
    },
    // heap based variable size
    array_literal: struct {
        dst: TypedOperand,
        elements: []ValueRef,
    },
    array_alloc: struct {
        dst: TypedOperand,
        len: TypedOperand,
    },
    // target[index] <- src
    subscript_store: SubscriptStore,
    // stack based fixed size array
    tuple_literal: struct {
        dst: TypedOperand,
        elements: []ValueRef,
    },
    // dst <- src[index]
    subscript: struct {
        dst: TypedOperand,
        src: TypedOperand,
        index: TypedOperand,
    },
    class_init: struct {
        dst: TypedOperand,
        class_id: ClassId,
        args: []TypedOperand,
    },
    // class pre `malloc` call
    class_alloc: struct {
        dst: TypedOperand,
    },
    // instance <- src[field_index]
    field_store: struct {
        instance: TypedOperand,
        field_index: usize,
        src: TypedOperand,
    },
    // dst <- instance[field_index]
    field_load: struct {
        dst: TypedOperand,
        instance: TypedOperand,
        field_index: usize,
    },
    /// gpu method
    gpu_launch: struct {
        kernel: []const u8,
        args: []TypedOperand,
        work_items: TypedOperand,
        workgroup_size: ?TypedOperand,
        sync: bool,
    },
    /// gpu method
    global_idx: struct {
        dst: TypedOperand,
        // x=0, y=1, z=2
        axis: ValueRef,
    },
    local_idx: struct {
        dst: TypedOperand,
        // x=0, y=1, z=2
        axis: ValueRef,
    },
    workgroup_alloc: struct {
        dst: TypedOperand,
        byte_count: ValueRef,
    },
    instrinsic_call: struct {
        op: Intrinsic,
        dst: ?TypedOperand,
        args: []TypedOperand,
    },
    size_of: struct {
        dst: TypedOperand,
        operand_type: TypeInfo,
    },
    /// comptime value before specialization
    value_param: struct {
        dst: TypedOperand,
        id: TypeVarId,
    },
    // deglate to LIR impl
    lir: LirInstruction,
    unkown,

    pub fn deinit(self: *@This(), alloc: std.mem.Allocator) void {
        switch (self.*) {
            .parallel_copy => |pc| {
                alloc.free(pc.copies);
            },
            .phi => |phi| {
                alloc.free(phi.inputs);
            },
            .function_param => |fp| {
                alloc.free(fp.label);
                alloc.free(fp.name);
            },
            .tuple_literal => |tl| {
                alloc.free(tl.elements);
            },
            .array_literal => |al| {
                alloc.free(al.elements);
            },
            .gpu_launch => |gl| {
                alloc.free(gl.kernel);
                alloc.free(gl.args);
            },
            .class_init => |ci| {
                alloc.free(ci.args);
            },
            .instrinsic_call => |ic| {
                alloc.free(ic.args);
            },
            .closure_create => |cc| {
                alloc.free(cc.label);
                alloc.free(cc.captures);
            },
            .closure_call => |cc| {
                alloc.free(cc.args);
            },
            .size_of => |so| {
                so.operand_type.deinit(alloc);
            },
            .lir => |*lir| lir.deinit(alloc),
            else => {},
        }
    }

    pub fn printFn(self: @This()) !void {
        switch (self) {
            .print => |p| {
                debugPrint("print ", .{});
                p.src.operand.print();
                debugPrint("\n", .{});
            },
            .range => |r| {
                r.dst.operand.print();
                debugPrint(" <- range(", .{});
                r.start.operand.print();
                debugPrint(", ", .{});
                r.end.operand.print();
                debugPrint(")\n", .{});
            },
            .len => |l| {
                l.dst.operand.print();
                debugPrint(" <- len(", .{});
                l.src.operand.print();
                debugPrint(")\n", .{});
            },
            .phi => |p| {
                p.dst.operand.print();
                debugPrint(" <- phi (", .{});
                for (p.inputs, 0..) |phi, i| {
                    if (i != 0) debugPrint(", ", .{});
                    debugPrint("block{d}: ", .{phi.pred});
                    phi.value.operand.print();
                }
                debugPrint(")\n", .{});
            },
            .parallel_copy => |pc| {
                debugPrint("(", .{});
                for (pc.copies, 0..) |copy, i| {
                    if (i != 0) debugPrint(", ", .{});
                    copy.dst.operand.print();
                }
                debugPrint(") <- ", .{});
                debugPrint("(", .{});
                for (pc.copies, 0..) |copy, i| {
                    if (i != 0) debugPrint(", ", .{});
                    copy.src.print();
                }
                debugPrint(")\n", .{});
            },
            .tuple_literal => |tl| {
                tl.dst.operand.print();
                debugPrint(" <- [", .{});
                for (tl.elements, 0..) |elem, i| {
                    if (i != 0) debugPrint(", ", .{});
                    elem.print();
                }
                debugPrint("]\n", .{});
            },
            .subscript => |tl| {
                tl.dst.operand.print();
                debugPrint(" <- ", .{});
                tl.src.operand.print();
                debugPrint("(", .{});
                tl.index.operand.print();
                debugPrint(")\n", .{});
            },
            .array_literal => |al| {
                al.dst.operand.print();
                debugPrint(" <- [", .{});
                for (al.elements, 0..) |elem, i| {
                    if (i != 0) debugPrint(", ", .{});
                    elem.print();
                }
                debugPrint("]\n", .{});
            },
            .array_alloc => |aa| {
                aa.dst.operand.print();
                debugPrint(" <- array_empty(", .{});
                aa.len.operand.print();
                debugPrint(")", .{});
            },
            .subscript_store => |ss| {
                ss.target.operand.print();
                debugPrint("[", .{});
                ss.index.operand.print();
                debugPrint("] <- ", .{});
                ss.src.print();
                debugPrint("\n", .{});
            },
            .function_param => |fp| {
                fp.dst.operand.print();
                debugPrint(" <- param {d}\n", .{fp.index});
            },
            .gpu_launch => |gl| {
                debugPrint("{s}(", .{gl.kernel});
                for (gl.args) |arg| {
                    arg.operand.print();
                    debugPrint(", ", .{});
                }
                gl.work_items.operand.print();
                debugPrint(")\n", .{});
            },
            .global_idx => |gi| {
                gi.dst.operand.print();
                debugPrint(" <- global_id(", .{});
                gi.axis.print();
                debugPrint(")\n", .{});
            },
            .local_idx => |li| {
                li.dst.operand.print();
                debugPrint(" <- local_id(", .{});
                li.axis.print();
                debugPrint(")\n", .{});
            },
            // delegate to lir
            .lir => |l| try l.printFn(),
            else => |term| {
                std.debug.panic("ir instruction not impl: {s}", .{@tagName(term)});
                return error.NotImplemented;
            },
        }
    }

    pub fn replaceUses(self: *@This(), old: Operand, new: Operand) void {
        switch (self.*) {
            .range => |*r| {
                if (r.start.operand.equal(old)) r.start.operand = new;
                if (r.end.operand.equal(old)) r.end.operand = new;
            },
            .len => |*l| {
                if (l.src.operand.equal(old)) l.src.operand = new;
            },
            .subscript => |*tl| {
                if (tl.src.operand.equal(old)) tl.src.operand = new;
                if (tl.index.operand.equal(old)) tl.index.operand = new;
            },
            .tuple_literal => |*tl| {
                for (tl.elements) |*elem| {
                    switch (elem.*) {
                        .top => |*top| {
                            if (top.operand.equal(old)) top.*.operand = new;
                        },
                        .constant => {},
                    }
                }
            },
            .array_alloc => |*aa| {
                if (aa.len.operand.equal(old)) aa.len.operand = new;
            },
            .subscript_store => |*ss| {
                if (ss.target.operand.equal(old)) ss.target.operand = new;
                if (ss.index.operand.equal(old)) ss.index.operand = new;
                switch (ss.src) {
                    .top => |*top| {
                        if (top.operand.equal(old)) top.operand = new;
                    },
                    .constant => {},
                }
            },
            .field_load => |*fl| {
                if (fl.instance.operand.equal(old)) fl.instance.operand = new;
            },
            .global_idx => |*gi| {
                switch (gi.axis) {
                    .top => |*top| {
                        if (top.operand.equal(old)) {
                            top.operand = new;
                        }
                    },
                    else => {},
                }
            },
            .workgroup_alloc => {},
            .hash => |*h| {
                if (h.src.operand.equal(old)) h.src.operand = new;
            },
            // delegate to lir
            .lir => |*l| {
                l.replaceUses(old, new);
            },
            else => |e| {
                debugPrint("uses cant handle {s}\n", .{@tagName(e)});
                unreachable;
            },
        }
    }

    pub fn replaceDefines(self: *@This(), old: Operand, new: Operand) void {
        switch (self.*) {
            .range => |*r| {
                if (r.dst.operand.equal(old)) r.dst.operand = new;
            },
            .len => |*l| {
                if (l.dst.operand.equal(old)) l.dst.operand = new;
            },
            .tuple_literal => |*tl| {
                if (tl.dst.operand.equal(old)) tl.dst.operand = new;
            },
            .array_literal => |*al| {
                if (al.dst.operand.equal(old)) al.dst.operand = new;
            },
            .array_alloc => |*aa| {
                if (aa.dst.operand.equal(old)) aa.dst.operand = new;
            },
            .subscript => |*s| {
                if (s.dst.operand.equal(old)) s.dst.operand = new;
            },
            .function_param => |*fp| {
                if (fp.dst.operand.equal(old)) fp.dst.operand = new;
            },
            .global_idx => |*gi| {
                if (gi.dst.operand.equal(old)) {
                    gi.dst.operand = new;
                }
            },
            .workgroup_alloc => |*wa| {
                if (wa.dst.operand.equal(old)) {
                    wa.dst.operand = new;
                }
            },
            .hash => |*h| {
                if (h.dst.operand.equal(old)) h.dst.operand = new;
            },
            .lir => |*l| {
                l.replaceDefines(old, new);
            },
            else => |e| {
                debugPrint("replaceDefines cant handle {s}\n", .{@tagName(e)});
                unreachable;
            },
        }
    }

    pub fn getDefines(instruction: Instruction) ?SeenValue {
        var addressable_instruction = instruction;
        const define = addressable_instruction.getDefinePtrs() orelse {
            return null;
        };
        return define.value();
    }

    pub fn getDefinePtrs(instruction: *Instruction) ?SeenValuePtr {
        return switch (instruction.*) {
            .phi => |*pi| .{ .top = &pi.dst },
            .range => |*r| .{ .top = &r.dst },
            .len => |*l| .{ .top = &l.dst },
            .tuple_literal => |*tl| .{ .top = &tl.dst },
            .subscript => |*tl| .{ .top = &tl.dst },
            .array_literal => |*al| .{ .top = &al.dst },
            .array_alloc => |*aa| .{ .top = &aa.dst },
            .subscript_store => null,
            .print => null,
            .hash => |*h| .{ .top = &h.dst },
            .function_param => |*fp| .{ .top = &fp.dst },
            .global_idx => |*gi| .{ .top = &gi.dst },
            .local_idx => |*li| .{ .top = &li.dst },
            .gpu_launch => null,
            .workgroup_alloc => |*wa| .{ .top = &wa.dst },
            .field_store => null,
            .field_load => |*fl| .{ .top = &fl.dst },
            .class_init => |*ci| .{ .top = &ci.dst },
            .class_alloc => |*ca| .{ .top = &ca.dst },
            .closure_create => |*cc| .{ .top = &cc.dst },
            .size_of => |*so| .{ .top = &so.dst },
            .value_param => |*vp| .{ .top = &vp.dst },
            .lir => |*l| return l.getDefinePtrs(),
            else => |e| {
                debugPrint("getDefines cant handle {s}\n", .{@tagName(e)});
                unreachable;
            },
        };
    }

    pub fn getUses(instruction: Instruction, alloc: std.mem.Allocator) !ArrayList(SeenValue) {
        var addressable_instruction = instruction;
        var uses = try addressable_instruction.getUsePtrs(alloc);
        defer uses.deinit(alloc);

        var result: ArrayList(SeenValue) = .empty;
        errdefer result.deinit(alloc);

        for (uses.items) |use| {
            try result.append(alloc, use.value());
        }
        return result;
    }

    pub fn getUsePtrs(instruction: *Instruction, alloc: std.mem.Allocator) !ArrayList(SeenValuePtr) {
        var res: ArrayList(SeenValuePtr) = .empty;
        errdefer res.deinit(alloc);

        switch (instruction.*) {
            .phi => |*pi| {
                for (pi.inputs) |*phi_input| {
                    try res.append(alloc, .{ .top = &phi_input.value });
                }
            },
            .print => |*pi| {
                try res.append(alloc, .{ .top = &pi.src });
                if (pi.end) |*end| {
                    try res.append(alloc, .{ .top = end });
                }
            },
            .hash => |*h| {
                try res.append(alloc, .{ .top = &h.src });
            },
            .range => |*r| {
                try res.append(alloc, .{ .top = &r.start });
                try res.append(alloc, .{ .top = &r.end });
            },
            .len => |*l| {
                try res.append(alloc, .{ .top = &l.src });
            },
            .tuple_literal => |*tl| {
                for (tl.elements) |*elem| {
                    switch (elem.*) {
                        .top => |*top| try res.append(alloc, .{ .top = top }),
                        .constant => {},
                    }
                }
            },
            .subscript => |*s| {
                try res.append(alloc, .{ .top = &s.src });
                try res.append(alloc, .{ .top = &s.index });
            },
            .array_literal => |*al| {
                for (al.elements) |*elem| {
                    switch (elem.*) {
                        .top => |*top| try res.append(alloc, .{ .top = top }),
                        .constant => {},
                    }
                }
            },
            .array_alloc => |*aa| {
                try res.append(alloc, .{ .top = &aa.len });
            },
            .subscript_store => |*ss| {
                try res.append(alloc, .{ .top = &ss.target });
                try res.append(alloc, .{ .top = &ss.index });
                switch (ss.src) {
                    .top => |*top| {
                        try res.append(alloc, .{ .top = top });
                    },
                    .constant => {},
                }
            },
            .function_param => {},
            .global_idx => |*gi| {
                switch (gi.axis) {
                    .top => |*top| {
                        try res.append(alloc, .{ .top = top });
                    },
                    else => {},
                }
            },
            .local_idx => |*li| {
                switch (li.axis) {
                    .top => |*top| {
                        try res.append(alloc, .{ .top = top });
                    },
                    else => {},
                }
            },
            .gpu_launch => |*gl| {
                for (gl.args) |*arg| {
                    try res.append(alloc, .{ .top = arg });
                }
                try res.append(alloc, .{ .top = &gl.work_items });
                if (gl.workgroup_size) |*ws| {
                    try res.append(alloc, .{ .top = ws });
                }
            },
            .workgroup_alloc => |*wa| {
                switch (wa.byte_count) {
                    .top => |*top| try res.append(alloc, .{ .top = top }),
                    .constant => {},
                }
            },
            .field_store => |*fs| {
                try res.append(alloc, .{ .top = &fs.instance });
                try res.append(alloc, .{ .top = &fs.src });
            },
            .field_load => |*fl| {
                try res.append(alloc, .{ .top = &fl.instance });
            },
            .class_alloc => {},
            .class_init => |*ci| {
                for (ci.args) |*arg| {
                    try res.append(alloc, .{ .top = arg });
                }
            },
            .closure_create => |*cc| {
                for (cc.captures) |*capture| {
                    try res.append(alloc, .{ .top = capture });
                }
            },
            .size_of => {},
            .value_param => {},
            .lir => |*l| return l.getUsePtrs(alloc),
            else => |e| {
                debugPrint("getUses cant handle {s}\n", .{@tagName(e)});
                unreachable;
            },
        }
        return res;
    }

    pub fn clone(self: *@This(), alloc: std.mem.Allocator) !@This() {
        return switch (self.*) {
            .function_param => |fp| .{ .function_param = .{
                .label = try alloc.dupe(u8, fp.label),
                .dst = fp.dst,
                .name = try alloc.dupe(u8, fp.name),
                .index = fp.index,
            } },
            .print => |p| .{ .print = .{
                .src = p.src,
                .end = p.end,
            } },
            .subscript => |s| .{ .subscript = .{
                .dst = s.dst,
                .src = s.src,
                .index = s.index,
            } },
            .len => |l| .{ .len = .{
                .dst = l.dst,
                .src = l.src,
            } },
            .range => |r| .{ .range = .{
                .dst = r.dst,
                .start = r.start,
                .end = r.end,
            } },
            .phi => |p| blk: {
                var phi_inputs = try alloc.alloc(PhiInput, p.inputs.len);
                for (p.inputs, 0..) |input, i| {
                    phi_inputs[i] = input;
                }
                break :blk .{
                    .phi = .{
                        .dst = p.dst,
                        .inputs = phi_inputs,
                    },
                };
            },
            .subscript_store => |ss| .{
                .subscript_store = .{
                    .target = ss.target,
                    .index = ss.index,
                    .src = ss.src,
                },
            },
            .array_literal => |al| blk: {
                const elements = try alloc.alloc(ValueRef, al.elements.len);
                for (al.elements, 0..) |elem, i| {
                    elements[i] = elem;
                }
                break :blk .{ .array_literal = .{
                    .dst = al.dst,
                    .elements = elements,
                } };
            },
            .array_alloc => |aa| .{ .array_alloc = .{
                .dst = aa.dst,
                .len = aa.len,
            } },
            .tuple_literal => |tl| blk: {
                const elements = try alloc.alloc(ValueRef, tl.elements.len);
                for (tl.elements, 0..) |elem, i| {
                    elements[i] = elem;
                }
                break :blk .{ .tuple_literal = .{
                    .dst = tl.dst,
                    .elements = elements,
                } };
            },
            .gpu_launch => |gl| blk: {
                const args = try alloc.alloc(TypedOperand, gl.args.len);
                for (gl.args, 0..) |arg, i| {
                    args[i] = arg;
                }
                break :blk .{ .gpu_launch = .{
                    .kernel = try alloc.dupe(u8, gl.kernel),
                    .args = args,
                    .work_items = gl.work_items,
                    .workgroup_size = gl.workgroup_size,
                    .sync = gl.sync,
                } };
            },
            .workgroup_alloc => |wa| .{ .workgroup_alloc = .{
                .dst = wa.dst,
                .byte_count = wa.byte_count,
            } },
            .global_idx => |gi| .{ .global_idx = .{
                .dst = gi.dst,
                .axis = gi.axis,
            } },
            .local_idx => |li| .{ .local_idx = .{
                .dst = li.dst,
                .axis = li.axis,
            } },
            .field_store => |fs| .{ .field_store = .{
                .instance = fs.instance,
                .field_index = fs.field_index,
                .src = fs.src,
            } },
            .field_load => |fl| .{ .field_load = .{
                .dst = fl.dst,
                .instance = fl.instance,
                .field_index = fl.field_index,
            } },
            .class_alloc => |ca| .{ .class_alloc = .{
                .dst = ca.dst,
            } },
            .closure_create => |cc| blk: {
                const captures = try alloc.alloc(TypedOperand, cc.captures.len);
                for (cc.captures, 0..) |capture, i| {
                    captures[i] = capture;
                }
                break :blk .{ .closure_create = .{
                    .dst = cc.dst,
                    .label = try alloc.dupe(u8, cc.label),
                    .captures = captures,
                } };
            },
            .hash => |h| .{ .hash = .{
                .dst = h.dst,
                .src = h.src,
            } },
            .size_of => |so| .{ .size_of = .{
                .dst = so.dst,
                .operand_type = try so.operand_type.clone(alloc),
            } },
            .value_param => |vp| .{
                .value_param = .{
                    .dst = vp.dst,
                    .id = vp.id,
                },
            },
            .lir => |*lir| .{
                .lir = try lir.clone(alloc),
            },
            else => |e| {
                std.debug.print("cant handle {s}\n", .{@tagName(e)});
                return error.NotImpl;
            },
        };
    }

    /// adapts instruction to special function
    pub fn remapInstruction(
        instruction: *@This(),
        new_function_id: usize,
        bindings: *TypeBindings,
        type_store: *TypeStore,
        alloc: std.mem.Allocator,
    ) !void {
        if (instruction.getDefinePtrs()) |define| {
            switch (define) {
                .top => |top| {
                    top.operand = top.operand.withFunctionId(new_function_id);
                    const concrete_type = try type_store.substitute(top.type, bindings, alloc);
                    top.type = concrete_type;
                },
                .local => {},
            }
        }

        var uses = try instruction.getUsePtrs(alloc);
        defer uses.deinit(alloc);
        for (uses.items) |use| {
            switch (use) {
                .top => |top| {
                    top.operand = top.operand.withFunctionId(new_function_id);
                    const concrete_type = try type_store.substitute(top.type, bindings, alloc);
                    top.type = concrete_type;
                },
                .local => {},
            }
        }

        switch (instruction.*) {
            .value_param => |vp| {
                const value = bindings.get(vp.id) orelse return error.ExpectedBinding;
                const dst_type = type_store.get(vp.dst.type);
                instruction.* = .{ .lir = .{ .move = .{
                    .dst = vp.dst,
                    .src = .{ .constant = try value.coherce(dst_type, type_store.*, alloc) },
                } } };
            },
            .size_of => |*so| {
                const tid = try type_store.intern(so.operand_type, alloc);
                const concrete = try type_store.substitute(tid, bindings, alloc);
                so.operand_type.deinit(alloc);
                so.operand_type = type_store.get(concrete);
            },
            .lir => |*lir| switch (lir.*) {
                .function_call => |*fc| {
                    for (fc.comptime_args) |*arg| {
                        if (arg.* != .type) continue;
                        const t = type_store.get(arg.*.type);
                        // bind generics
                        if (t == .type_variable) {
                            arg.* = bindings.get(t.type_variable.id) orelse return error.ExpectedBinding;
                        } else {
                            arg.type = try type_store.substitute(arg.*.type, bindings, alloc);
                        }
                    }
                },
                .move => |*move| switch (move.src) {
                    .constant => |constant| {
                        const dst_type = type_store.get(move.dst.type);
                        move.src = .{
                            .constant = try constant.coherce(dst_type, type_store.*, alloc),
                        };
                    },
                    else => {},
                },
                .cast => |cast| {
                    if (cast.src.type == cast.dst.type) {
                        lir.* = .{ .move = .{
                            .dst = cast.dst,
                            .src = .{ .top = cast.src },
                        } };
                    }
                },
                else => {},
            },
            else => {},
        }
    }
};
