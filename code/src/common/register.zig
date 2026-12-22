const std = @import("std");
const Operand = @import("alloc.zig").Operand;

pub const RegisterType = enum {
    /// general purpose register
    gp,
    /// floating point register
    f,
    /// scalar general purpose register
    sgpr,
    /// vector general purpose register
    vgpr,

    /// size in bytes of a single register
    pub fn width(self: @This()) u8 {
        return switch (self) {
            .gp, .f => 8,
            .sgpr, .vgpr => 4,
        };
    }
};

pub const RegisterMask = u64;

pub const RegisterFile = struct {
    count: u16,
    type: RegisterType,
    forbidden_mask: RegisterMask,

    /// how many colors are available to this node
    pub fn legalCount(self: @This(), forbidden_colors: RegisterMask) u16 {
        // b00...1111
        const shift: u6 = @intCast(64 - self.count);
        const all_ones: RegisterMask = std.math.maxInt(RegisterMask);
        const mask = all_ones >> shift;
        return self.count - @popCount(mask & forbidden_colors);
    }
};

pub const RegisterOperand = struct {
    operand: Operand,
    register_type: RegisterType,
};

pub const RegisterClass = struct {
    type: RegisterType,
    /// the number of registers needed
    count: u8,
};

pub const RegisterClasses = struct {
    map: std.AutoHashMap(Operand, RegisterClass),

    pub fn init(alloc: std.mem.Allocator) @This() {
        return .{
            .map = .init(alloc),
        };
    }

    pub fn deinit(self: *@This()) void {
        self.map.deinit();
    }

    pub fn put(self: *@This(), key: Operand, value: RegisterClass) !void {
        try self.map.put(key, value);
    }

    pub fn get(self: *const @This(), operand: Operand) !RegisterClass {
        return switch (operand) {
            .reg => |reg| .{
                .type = reg.type,
                .count = reg.count(),
            },
            // HACK: we are going to give mem a register type
            .temp, .mem => self.map.get(operand) orelse {
                std.debug.print("missing register class for ", .{});
                operand.print();
                std.debug.print("\n", .{});
                return error.CantFindRegisterClass;
            },
            .unknown => return error.UnknownOperand,
            // else => unreachable,
        };
    }
};
