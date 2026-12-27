const std = @import("std");
const Instruction = @import("mir.zig").Instruction;
const LirInstruction = @import("lir.zig").Instruction;
const ArrayList = std.ArrayList;
const TypeInfo = @import("types.zig").TypeInfo;
const TypedOperand = @import("alloc.zig").TypedOperand;
const TypeStore = @import("types.zig").TypeStore;
const TypeId = @import("types.zig").TypeId;
const TypeVarId = @import("types.zig").TypeVarId;
const Operand = @import("alloc.zig").Operand;
const RegisterType = @import("register.zig").RegisterType;
const RegisterClass = @import("register.zig").RegisterClass;

pub const SeenValuePtr = union(enum) {
    top: *TypedOperand,
    local: *LocalId,

    pub fn value(self: @This()) SeenValue {
        return switch (self) {
            .top => |top| .{ .top = top.* },
            .local => |local| .{ .local = local.* },
        };
    }
};

pub const SeenValue = union(enum) {
    top: TypedOperand,
    local: LocalId,
};

// TODO: rename id -> target_id
// index -> color
pub const PhysicalReg = struct {
    /// target-specific architectural register id
    id: u8,
    /// index within register class
    index: u8,
    type: RegisterType,
    /// measured in bytes
    width: u8,

    pub fn equal(self: @This(), other: @This()) bool {
        return self.id == other.id and self.index == other.index and self.type == other.type and self.width == other.width;
    }

    /// the nunber of registers required
    pub fn count(self: @This()) u8 {
        return @divExact(self.width, self.type.width());
    }
};

pub const BlockId = u32;
// python defined variable
pub const LocalId = u32;
// scope of our variable
pub const ScopeId = u16;

pub const LocalInfo = struct {
    id: LocalId,
    name: []const u8,
    type: TypeId,

    pub fn clone(self: @This(), alloc: std.mem.Allocator) !@This() {
        return .{
            .id = self.id,
            .name = try alloc.dupe(u8, self.name),
            .type = self.type,
        };
    }
};

const Side = enum { lhs, rhs };

const OperatorCandidate = struct {
    receiver: Side,
    method: []const u8,
};

pub const BinOp = enum {
    add,
    sub,
    mul,
    div,
    floor_div,
    mod,
    lshift,
    rshift,
    matmul,
    pow,
    unknown,

    pub fn symbol(self: @This()) []const u8 {
        return switch (self) {
            .add => "+",
            .sub => "-",
            .mul => "*",
            .matmul => "@",
            .div => "/",
            .floor_div => "//",
            .pow => "^",
            .mod => "%",
            else => |e| {
                std.debug.print("uses cant handle {s}\n", .{@tagName(e)});
                unreachable;
            },
        };
    }

    pub fn toClassBuiltin(self: @This()) []const u8 {
        return switch (self) {
            .add => "__add__",
            .sub => "__sub__",
            .mul => "__mul__",
            .matmul => "__matmul__",
            .div => "__truediv__",
            .pow => "__pow__",
            else => unreachable,
        };
    }

    pub fn operatorCandidates(self: @This()) []const OperatorCandidate {
        return switch (self) {
            .add => &.{ .{ .receiver = .lhs, .method = "__add__" }, .{ .receiver = .rhs, .method = "__radd__" } },
            .sub => &.{ .{ .receiver = .lhs, .method = "__sub__" }, .{ .receiver = .rhs, .method = "__rsub__" } },
            .mul => &.{ .{ .receiver = .lhs, .method = "__mul__" }, .{ .receiver = .rhs, .method = "__rmul__" } },
            .div => &.{ .{ .receiver = .lhs, .method = "__truediv__" }, .{ .receiver = .rhs, .method = "__rtruediv__" } },
            .matmul => &.{ .{ .receiver = .lhs, .method = "__matmul__" }, .{ .receiver = .rhs, .method = "__rmatmul__" } },
            .pow => &.{ .{ .receiver = .lhs, .method = "__pow__" }, .{ .receiver = .rhs, .method = "__rpow__" } },
            else => |e| {
                std.debug.print("cant handle {s}\n", .{@tagName(e)});
                unreachable;
            },
        };
    }

    pub fn isCommutative(self: @This()) bool {
        return switch (self) {
            .add, .mul => true,
            .sub, .div, .floor_div, .mod, .lshift, .rshift, .matmul => false,
            else => unreachable,
        };
    }
};

pub const UnaryOp = enum {
    neg,
    logical_not,
    sqrt,
    exp2,

    pub fn toClassBuiltin(self: @This()) ?[]const u8 {
        return switch (self) {
            .neg => "__neg__",
            else => null,
        };
    }
};

pub const RuntimeConstant = union(enum) {
    f64: f64,
    f32: f32,
    integer: i64,
    b16: u16,
};

pub const ConstValue = union(enum) {
    i64: i64,
    i32: i32,
    bool: bool,
    f64: f64,
    f32: f32,
    f16: f16,
    /// consider a dedicated type in future
    bf16: u16,
    char: u8,
    /// first class types as values
    type: TypeId,
    none,

    pub fn toRuntimeConstant(self: @This()) !RuntimeConstant {
        return switch (self) {
            .i64, .i32, .bool, .char => .{ .integer = try self.valueAsIntImm() },
            .none => .{ .integer = 0 },
            .f64 => |f| .{ .f64 = f },
            .f32 => |f| .{ .f32 = f },
            .f16 => |v| .{ .b16 = @bitCast(v) },
            .bf16 => |v| .{ .b16 = v },
            else => unreachable,
        };
    }

    pub fn print(self: @This()) void {
        switch (self) {
            .i64, .i32 => |i| std.debug.print("{d}", .{i}),
            .bool => |b| std.debug.print("{}", .{b}),
            .f64, .f32, .f16, .bf16 => |f| std.debug.print("{}", .{f}),
            .char => |c| std.debug.print("{}", .{c}),
            .none => std.debug.print("none", .{}),
            .type => |id| std.debug.print("type{d}", .{id}),
        }
    }

    /// return size in bytes
    pub fn size(self: @This()) usize {
        return switch (self) {
            .float, .i64 => 8,
            .i32 => 4,
            .bool, .char => 1,
        };
    }

    pub fn toType(self: @This()) TypeInfo {
        return switch (self) {
            .i64 => .i64,
            .i32 => .i32,
            .bool => .bool,
            .f64 => .f64,
            .f32 => .f32,
            .f16 => .f16,
            .bf16 => .bf16,
            .char => .char,
            .none => .none,
            .type => |id| .{ .meta_type = id },
        };
    }

    pub fn valueAsIntImm(self: @This()) !i64 {
        return switch (self) {
            .i64 => |v| v,
            .i32 => |v| @intCast(v),
            .bool => |v| @intFromBool(v),
            .char => |v| @intCast(v),
            .f64, .f32, .f16, .bf16, .none, .type => return error.BadState,
        };
    }

    pub fn isZero(self: @This()) bool {
        return switch (self) {
            .i64 => |i| i == 0,
            .i32 => |i| i == 0,
            .f64 => |f| f == 0.0,
            .f32 => |f| f == 0.0,
            .f16 => |f| f == 0.0,
            .bf16 => |f| f == 0.0,
            .bool => |b| !b,
            .char => |c| c == 0,
            .none => false,
            .type => unreachable,
        };
    }
    pub fn isOne(self: @This()) bool {
        return switch (self) {
            .i64 => |i| i == 1,
            .i32 => |i| i == 1,
            .f64 => |f| f == 1.0,
            .f32 => |f| f == 1.0,
            .f16 => |f| f == 1.0,
            .bf16 => |f| f == 0x3F80,
            .bool => |b| b,
            .char => |c| c == 1,
            .none => false,
            .type => unreachable,
        };
    }

    pub fn coherce(self: @This(), expected_type: ?TypeInfo, type_store: TypeStore, alloc: std.mem.Allocator) !@This() {
        const t = expected_type orelse return self;
        if (t.containsGenericVariable(null, type_store)) return self;
        return switch (self) {
            .i64 => |value| switch (t) {
                .i64, .@"enum" => self,
                .i32 => .{ .i32 = @intCast(value) },
                .f64 => .{ .f64 = @floatFromInt(value) },
                .f32 => .{ .f32 = @floatFromInt(value) },
                .f16 => .{ .f16 = @floatFromInt(value) },
                .bf16 => blk: {
                    const f: f32 = @floatFromInt(value);
                    const bits: u32 = @bitCast(f);
                    break :blk .{ .bf16 = @truncate(bits >> 16) };
                },
                .bool => .{ .bool = value != 0 },
                else => {
                    const lhs = try self.toType().toString(type_store, alloc);
                    defer alloc.free(lhs);
                    const rhs = try t.toString(type_store, alloc);
                    defer alloc.free(rhs);
                    std.debug.print("trying to coherce from {s} to {s}\n", .{ lhs, rhs });
                    return error.InvalidConstantCohersion;
                },
            },
            .f64 => |value| switch (t) {
                .f64 => self,
                .f32 => .{ .f32 = @floatCast(value) },
                .f16 => .{ .f16 = @floatCast(value) },
                .bf16 => blk: {
                    const f: f32 = @floatCast(value);
                    const bits: u32 = @bitCast(f);
                    break :blk .{ .bf16 = @truncate(bits >> 16) };
                },
                else => return error.InvalidConstantCohersion,
            },
            else => return self,
        };
    }

    pub fn toBits(self: @This()) u64 {
        return switch (self) {
            inline .i64, .f64 => |v| @bitCast(v),
            inline .i32, .f32 => |v| @as(u32, @bitCast(v)),
            .f16 => |v| @as(u16, @bitCast(v)),
            .none => 0,
            .bool => |b| @intFromBool(b),
            inline .char, .bf16, .type => |v| v,
        };
    }

    const Key = struct {
        tag: std.meta.Tag(ConstValue),
        bits: u64,
    };

    pub fn key(self: @This()) Key {
        return .{
            .tag = std.meta.activeTag(self),
            .bits = self.toBits(),
        };
    }
};

pub const ValueRef = union(enum) {
    top: TypedOperand,
    constant: ConstValue,

    pub fn toType(self: @This(), type_store: TypeStore) !TypeInfo {
        return switch (self) {
            .constant => |c| c.toType(),
            .top => |top| type_store.get(top.type),
        };
    }

    pub fn print(self: @This()) void {
        switch (self) {
            .top => |top| top.operand.print(),
            .constant => |c| c.print(),
        }
    }

    pub fn clone(self: *const @This()) !@This() {
        return switch (self.*) {
            .constant => |constant| .{ .constant = constant },
            .top => |top| .{ .top = top },
        };
    }
};

pub const CmpOp = enum {
    eq,
    neq,
    lt,
    lte,
    gt,
    gte,
    contains,
    not_contains,
    is,
    is_not,

    pub fn symbol(self: @This()) []const u8 {
        return switch (self) {
            .eq => "==",
            .neq => "!=",
            .lt => "<",
            .lte => "<=",
            .gt => ">",
            .gte => ">=",
            else => unreachable,
        };
    }

    pub fn condForCmp(op: @This()) []const u8 {
        return switch (op) {
            .eq => "eq",
            .neq => "ne",
            .lt => "lt",
            .lte => "le",
            .gt => "gt",
            .gte => "ge",
            else => unreachable,
        };
    }

    pub fn toClassBuiltin(self: @This()) ?[]const u8 {
        return switch (self) {
            .eq => "__eq__",
            .neq => "__ne__",
            .lt => "__lt__",
            .lte => "__le__",
            .gt => "__gt__",
            .gte => "__ge__",
            // elsewhere, we negate not_contains
            .contains, .not_contains => "__contains__",
            // operations cant be overwritten
            .is, .is_not => null,
        };
    }

    pub fn operatorCandidates(self: @This()) []const OperatorCandidate {
        return switch (self) {
            .eq => &.{ .{ .receiver = .lhs, .method = "__eq__" }, .{ .receiver = .rhs, .method = "__eq__" } },
            .neq => &.{ .{ .receiver = .lhs, .method = "__ne__" }, .{ .receiver = .rhs, .method = "__ne__" } },
            .lt => &.{ .{ .receiver = .lhs, .method = "__lt__" }, .{ .receiver = .rhs, .method = "__lt__" } },
            .lte => &.{ .{ .receiver = .lhs, .method = "__le__" }, .{ .receiver = .rhs, .method = "__le__" } },
            .gt => &.{ .{ .receiver = .lhs, .method = "__gt__" }, .{ .receiver = .rhs, .method = "__gt__" } },
            .gte => &.{ .{ .receiver = .lhs, .method = "__ge__" }, .{ .receiver = .rhs, .method = "__ge__" } },
            .contains, .not_contains => &.{.{ .receiver = .rhs, .method = "__contains__" }},
            // operations cant be overwritten
            .is, .is_not => &.{},
        };
    }
};

pub const BasicBlock = struct {
    id: BlockId,
    instructions: ArrayList(Instruction),
    // [fn A: block 0] [fn A: block 1] [fn B: block 0]...
    predecessors: ArrayList(BlockId),
    successors: ArrayList(BlockId),

    pub fn init(id: BlockId) BasicBlock {
        return .{
            .id = id,
            .instructions = .empty,
            .predecessors = .empty,
            .successors = .empty,
        };
    }

    pub fn deinit(self: *@This(), alloc: std.mem.Allocator) void {
        for (self.instructions.items) |*instruction| {
            instruction.deinit(alloc);
        }
        self.instructions.deinit(alloc);
        self.predecessors.deinit(alloc);
        self.successors.deinit(alloc);
    }

    pub fn lowerBlock(self: @This(), alloc: std.mem.Allocator) !LirBasicBlock {
        const instructions = try alloc.alloc(LirInstruction, self.instructions.items.len);
        for (self.instructions.items, 0..) |*instruction, i| {
            if (instruction.* != .lir) {
                std.debug.print("cant handle {s}\n", .{@tagName(instruction.*)});
                return error.InvalidLirInstruction;
            }
            instructions[i] = instruction.lir;
        }
        return .{
            .id = self.id,
            .instructions = instructions,
        };
    }
};

pub const LirBasicBlock = struct {
    id: BlockId,
    instructions: []const LirInstruction,
};
