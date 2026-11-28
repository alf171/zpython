pub const GpuAbi = @import("../gpu_abi.zig").GpuAbi;
const RegisterType = @import("common").register.RegisterType;
const PhysicalReg = @import("common").ir.PhysicalReg;

fn registerRange(comptime reg_type: RegisterType, comptime first_id: u8, comptime count: usize) [count]PhysicalReg {
    var registers: [count]PhysicalReg = undefined;
    for (0..count) |color| {
        registers[color] = .{
            .id = first_id + @as(u8, @intCast(color)),
            .index = @intCast(color),
            .type = reg_type,
            .width = 4,
        };
    }
    return registers;
}

// in order to support 64 bit data types, reserve to registers per color
// s[0:1] dispatcher pointer
// s[2:3] kernel arg pointer
// s4 group id x
// s5 group id y
// s6 group id z
// ...
const sgpr_allocatable_regs = registerRange(.sgpr, 8, 15);
// v0 contains workgroup info (v1-v63)
const vgpr_allocatable_regs = registerRange(.vgpr, 1, 63);
// s23-s38 are scratch
const sgpr_scratch_regs = registerRange(.sgpr, 23, 16);
// v64, v65 are scratch
const vgpr_scratch_regs = registerRange(.vgpr, 64, 2);

pub const Rdna3Abi = GpuAbi.init(&sgpr_allocatable_regs, &vgpr_allocatable_regs, &sgpr_scratch_regs, &vgpr_scratch_regs);
