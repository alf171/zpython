pub const loop = @import("loop.zig");
pub const reg_alloc = @import("reg_alloc.zig");
pub const reg_class = @import("reg_class.zig");
pub const live = @import("live.zig");
pub const igraph = @import("igraph.zig");
pub const color = @import("color.zig");
pub const precolor = @import("pre_color.zig");
pub const phi = @import("phi.zig");
pub const parallel_copies = @import("parallel_copies.zig");
pub const apply_colors = @import("apply_colors.zig");
pub const identity = @import("identity.zig");
pub const math = @import("math.zig");
pub const copy = @import("optim/copy.zig");
pub const dead = @import("optim/dead.zig");
pub const peephole = @import("optim/peephole.zig");
pub const hoist = @import("optim/hoist.zig");
pub const address = @import("optim/address.zig");
pub const wait = @import("gpu/wait.zig");

test {
    @import("std").testing.refAllDecls(@This());
}
