const std = @import("std");

const c = @import("frontend").python.c;
const walkAstWithRuntime = @import("frontend").run.walkAstWithRuntime;
const tuple = @import("frontend").tuple;
const lazy = @import("frontend").lazy;
const array = @import("frontend").array;
const print = @import("frontend").print;
const hash = @import("frontend").hash;
const func = @import("frontend").func;
const closure = @import("frontend").closure;
const @"inline" = @import("frontend").@"inline";
const runtime = @import("frontend").runtime;
const class = @import("frontend").class;
const gpu = @import("frontend").gpu;
const generics = @import("frontend").generics;
const middle = @import("middle");
const backend = @import("backend");
const Assembler = @import("assembler").Assembler;
const Target = backend.Target;
const CompilationArifacts = backend.CompilationArifacts;
const metrics = @import("metrics.zig");
const loop = middle.loop;
const reg_alloc = middle.reg_alloc;
const reg_class = middle.reg_class;
const live = middle.live;
const igraph = middle.igraph;
const color = middle.color;
const apply_colors = middle.apply_colors;
const identity = middle.identity;
const wait = middle.wait;
const RegisterFile = @import("common").register.RegisterFile;
const precolor = middle.precolor;
const phi = middle.phi;
const parallel_copies = middle.parallel_copies;
const copy = middle.copy;
const dead = middle.dead;
const peephole = middle.peephole;
const math = middle.math;
const hoist = middle.hoist;
const FunctionType = @import("common").function.FunctionType;
const TimerMetrics = @import("common").timer.TimerMetrics;
const RegisterClass = @import("common").register.RegisterClass;

const underline_code = "\x1b[4m";
const reset_code = "\x1b[0m";

pub fn main(init: std.process.Init) !void {
    c.Py_Initialize();
    defer _ = c.Py_FinalizeEx();

    const arena = init.arena;
    const args = try init.minimal.args.toSlice(arena.allocator());
    const io = init.io;

    // var alloc = arena.allocator();
    var debug_alloc = std.heap.DebugAllocator(.{}){};
    defer {
        const status = debug_alloc.deinit();
        if (status == .leak) {
            std.debug.print("leaks detected\n", .{});
        }
    }
    const alloc = debug_alloc.allocator();

    if (args.len < 3) {
        std.debug.print("usage: {s} <input file> <output asm> [--run]\n", .{args[0]});
        return;
    }

    const input_file = args[1];
    const output_file = args[2];
    var should_run = false;
    var live_output = false;
    var should_optim = false;
    var should_dump_ir = false;
    var should_dump_live = false;
    var should_dump_stats = false;
    var should_dump_user_stats = false;
    var should_dump_time = false;
    var use_escape_codes = true;
    var std_lib_enabled = true;
    // default target
    var target: Target = .{
        .host = .X86,
        .device = .gfx1103,
    };
    var gpu_object: ?[]const u8 = null;
    for (args[3..]) |arg| {
        if (std.mem.eql(u8, arg, "--run")) should_run = true;
        if (std.mem.eql(u8, arg, "--live")) live_output = true;
        if (std.mem.eql(u8, arg, "--optim")) should_optim = true;
        if (std.mem.eql(u8, arg, "--dump-ir")) should_dump_ir = true;
        if (std.mem.eql(u8, arg, "--dump-live")) should_dump_live = true;
        if (std.mem.eql(u8, arg, "--dump-stats")) should_dump_stats = true;
        if (std.mem.eql(u8, arg, "--dump-user-stats")) should_dump_user_stats = true;
        if (std.mem.eql(u8, arg, "--dump-time")) should_dump_time = true;
        if (std.mem.eql(u8, arg, "--omit-escape-codes")) use_escape_codes = false;
        if (std.mem.eql(u8, arg, "--no-stdlib")) std_lib_enabled = false;
        // allow caller to decide their platform
        if (std.mem.eql(u8, arg, "--host=arm")) target.host = .ARM;
        if (std.mem.eql(u8, arg, "--host=x86")) target.host = .X86;
        if (std.mem.eql(u8, arg, "--device=host")) target.device = .host;
        if (std.mem.eql(u8, arg, "--device=gfx1103")) target.device = .gfx1103;
        if (std.mem.startsWith(u8, arg, "--gpu-object=")) gpu_object = arg["--gpu-object=".len..];
    }

    // walk user program
    var ir_program = walkAstWithRuntime(input_file, should_optim, use_escape_codes, std_lib_enabled, io, alloc) catch |err| switch (err) {
        error.DiagnosticReported => std.process.exit(1),
        else => return err,
    };
    defer ir_program.deinit(alloc);

    // rewrite layer
    var timer: TimerMetrics = .init();
    timer.begin(.frontend_total, io);
    try func.rewrite(&ir_program, alloc);
    try class.lowerCalls(&ir_program, alloc);
    try closure.rewrite(&ir_program, alloc);
    // classes can contain generics
    try generics.rewrite(&ir_program, alloc);
    // lower just the operators first
    try class.lowerOperators(&ir_program, alloc);
    // storage depends on generics
    try class.lowerStorage(&ir_program, alloc);
    try generics.rewrite(&ir_program, alloc);
    generics.dropTemplates(&ir_program, alloc);
    try @"inline".rewrite(&ir_program, alloc);
    try gpu.rewrite(&ir_program, alloc);
    try print.rewrite(&ir_program, alloc);
    try hash.rewrite(&ir_program, alloc);
    try lazy.rewrite(&ir_program, alloc);
    try array.rewrite(&ir_program, alloc);
    try tuple.rewrite(&ir_program, alloc);
    try math.rewrite(&ir_program, alloc);
    if (std_lib_enabled) {
        try runtime.injectCleanup(&ir_program, alloc);
    }
    try runtime.insertReturn(&ir_program, alloc);
    // TODO: code sink pass

    try phi.simplifyTrivial(&ir_program, alloc);
    if (should_optim) {
        try hoist.run(&ir_program, alloc);
    }
    // phi cleanup
    try phi.eliminatePhi(&ir_program, alloc);
    timer.finish(.frontend_total, io);

    timer.begin(.middle_total, io);
    timer.begin(.middle_pre_alloc, io);
    const host_platform = target.host.getPlatform();
    try precolor.apply(&ir_program, host_platform.abi, alloc);
    try parallel_copies.lower(&ir_program, alloc);

    // run optimization passses
    if (should_optim) {
        // expose constants to peephole
        try copy.run(&ir_program, alloc);
        try peephole.run(&ir_program, alloc);
        // cleanup peephole optims
        try copy.run(&ir_program, alloc);
    }
    timer.finish(.middle_pre_alloc, io);
    // dump ir after optim pass
    if (should_dump_ir) {
        std.debug.print("\n", .{});
        if (use_escape_codes) std.debug.print("{s}", .{underline_code});
        std.debug.print("post phi elimination:", .{});
        if (use_escape_codes) std.debug.print("{s}", .{reset_code});
        std.debug.print("\n", .{});
        try ir_program.print();
    }

    // setup register specifics
    timer.begin(.middle_reg_class, io);
    var reg_classes = try reg_class.classify(ir_program, alloc);
    defer reg_classes.deinit();
    timer.finish(.middle_reg_class, io);

    // run optimzation passes
    if (should_optim) {
        timer.begin(.middle_reg_alloc_build, io);
        var scratch_arena: std.heap.ArenaAllocator = .init(alloc);
        defer scratch_arena.deinit();
        const dca_program = try reg_alloc.build(ir_program, &reg_classes, scratch_arena.allocator());
        timer.finish(.middle_reg_alloc_build, io);

        timer.begin(.middle_liveness, io);
        try live.calculateLiveOut(&dca_program, scratch_arena.allocator());
        timer.finish(.middle_liveness, io);

        timer.begin(.middle_dead, io);
        try dead.run(&ir_program, &dca_program, alloc);
        timer.finish(.middle_dead, io);
    }

    const register_files = host_platform.abi.registerFiles();
    // generate interference graph
    var host_colors: color.ColoredGraph = .init(alloc);
    defer host_colors.deinit();
    var spill_rounds: std.EnumArray(FunctionType, usize) = .initFill(0);
    var spills_before_color: usize = 0;
    var spills_after_color: usize = 0;
    // FIXME: move this logic somewhere
    for (0..ir_program.functions.items.len + 1) |i| {
        const function = if (i == 0) &ir_program.main else &ir_program.functions.items[i - 1];
        if (function.kind != .host) continue;

        timer.begin(.middle_reg_alloc_build, io);
        var alloc_program = try reg_alloc.buildFunction(function.*, &reg_classes, alloc);
        timer.finish(.middle_reg_alloc_build, io);
        defer alloc_program.deinit(alloc);

        timer.begin(.middle_liveness, io);
        try live.calculateLiveOut(&alloc_program, alloc);
        timer.finish(.middle_liveness, io);
        if (should_dump_live) try function.dumpLiveness(&alloc_program);

        for (register_files) |register_file| {
            var result = try loop.run(
                function,
                &alloc_program,
                register_file,
                ir_program.type_store,
                should_optim,
                &timer,
                io,
                alloc,
            );
            defer result.graph.deinit();
            try host_colors.absorb(&result.graph);

            inline for (std.meta.tags(FunctionType)) |function_type| {
                spill_rounds.getPtr(function_type).* += result.spill_rounds.get(function_type);
            }
            spills_before_color += result.spill_before_color;
            spills_after_color += result.spill_after_color;
        }
    }

    // dump colored graph
    if (should_dump_ir) {
        std.debug.print("\n", .{});
        if (use_escape_codes) std.debug.print("{s}", .{underline_code});
        std.debug.print("post register allocation:", .{});
        if (use_escape_codes) std.debug.print("{s}", .{reset_code});
        std.debug.print("\n", .{});
        try ir_program.print();
    }

    var device_colors: color.ColoredGraph = .init(alloc);
    defer device_colors.deinit();
    switch (target.device) {
        .host => {},
        .gfx1103 => {
            const device_platform = target.device.getPlatform();

            for (ir_program.functions.items) |*function| {
                if (function.kind != .gpu_kernel) continue;
                timer.begin(.middle_reg_alloc_build, io);
                var function_alloc = try reg_alloc.buildFunction(function.*, &reg_classes, alloc);
                defer function_alloc.deinit(alloc);
                timer.finish(.middle_reg_alloc_build, io);

                timer.begin(.middle_liveness, io);
                try live.calculateLiveOut(&function_alloc, alloc);
                timer.finish(.middle_liveness, io);

                for (device_platform.abi.registerFiles()) |register_file| {
                    var result = try loop.run(
                        function,
                        &function_alloc,
                        register_file,
                        ir_program.type_store,
                        should_optim,
                        &timer,
                        io,
                        alloc,
                    );
                    defer result.graph.deinit();
                    try device_colors.absorb(&result.graph);
                }
                if (should_dump_live) try function.dumpLiveness(&function_alloc);
            }
            timer.begin(.middle_finalize, io);
            try apply_colors.run(&ir_program, &device_colors, device_platform.abi, .gpu_kernel, alloc);
            timer.finish(.middle_finalize, io);
        },
    }
    timer.begin(.middle_finalize, io);
    try apply_colors.run(&ir_program, &host_colors, host_platform.abi, .host, alloc);
    if (should_optim) try identity.run(&ir_program, alloc);
    // gpu pass to insert rdna3 waits
    try wait.run(&ir_program, alloc);
    timer.finish(.middle_finalize, io);
    timer.finish(.middle_total, io);

    timer.begin(.backend_total, io);
    timer.begin(.backend_codegen, io);
    var artifacts = try (backend.CompileRequest{
        .program = &ir_program,
        .target = target,
    }).compile(alloc);
    defer artifacts.deinit(alloc);
    timer.finish(.backend_codegen, io);

    if (should_dump_stats or should_dump_user_stats) {
        const stats = metrics.get(artifacts.host_asm, spill_rounds, target);
        stats.user.print(use_escape_codes);
        if (std_lib_enabled and !should_dump_user_stats) stats.runtime.print(use_escape_codes);
    }

    timer.begin(.backend_write_asm, io);
    // const output_file = std.fmt.allocPrint(alloc, &.{ "/tmp", }, args: anytype)
    try writeArtifact(output_file, artifacts.host_asm, io);
    if (artifacts.device_asm) |device_asm|
        try writeArtifact("/tmp/device.s", device_asm, io);
    timer.finish(.backend_write_asm, io);

    if (should_run) {
        timer.begin(.backend_assemble, io);
        if (artifacts.device_asm != null) {
            const device_asm_result = try runCommand(alloc, io, &.{
                "clang",
                "-target",
                "amdgcn-amd-amdhsa",
                "-mcpu=gfx1103",
                "-c",
                "/tmp/device.s",
                "-o",
                "/tmp/device.o",
            });
            defer alloc.free(device_asm_result.stdout);
            defer alloc.free(device_asm_result.stderr);

            const device_link_result = try runCommand(alloc, io, &.{
                "ld.lld",
                "-shared",
                "/tmp/device.o",
                "-o",
                "/tmp/device.co",
            });
            defer alloc.free(device_link_result.stdout);
            defer alloc.free(device_link_result.stderr);
        }
        const dir = std.fs.path.dirname(output_file) orelse ".";
        const stem = std.fs.path.stem(output_file);
        const obj_name = try std.fmt.allocPrint(alloc, "{s}.o", .{stem});
        defer alloc.free(obj_name);
        const obj_file = try std.fs.path.join(alloc, &.{ dir, obj_name });
        defer alloc.free(obj_file);

        try Assembler.run(.clang, .{
            .input_file = output_file,
            .output_file = obj_file,
            .target = target,
        }, io, alloc);
        timer.finish(.backend_assemble, io);

        // clang is doing all assembling
        // create /tmp/integration_out
        timer.begin(.backend_link, io);
        const clang_final_result = if (target.device == .host)
            try runCommand(alloc, io, &.{
                "clang",
                obj_file,
                "/tmp/malloc.o",
                // link against libm
                "-lm",
                "-o",
                "/tmp/integration_out",
            })
        else
            try runCommand(alloc, io, &.{
                "clang",
                obj_file,
                "/tmp/malloc.o",
                gpu_object.?,
                "-lhsa-runtime64",
                // link against libm
                "-lm",
                "-o",
                "/tmp/integration_out",
            });
        defer alloc.free(clang_final_result.stdout);
        defer alloc.free(clang_final_result.stderr);
        timer.finish(.backend_link, io);
        // run!
        timer.begin(.backend_execute, io);
        if (live_output) {
            var child = try std.process.spawn(io, .{
                .argv = &.{"/tmp/integration_out"},
                .stdout = .inherit,
                .stderr = .inherit,
            });
            defer child.kill(io);

            const term = try child.wait(io);
            timer.finish(.backend_execute, io);
            if (term != .exited or term.exited != 0) {
                std.debug.print("program terminated: {any}\n", .{term});
                return error.CommandFailed;
            }
        } else {
            const run_result = try runCommand(alloc, io, &.{"/tmp/integration_out"});
            timer.finish(.backend_execute, io);
            defer alloc.free(run_result.stdout);
            defer alloc.free(run_result.stderr);

            std.debug.print("\n", .{});
            if (use_escape_codes) std.debug.print("{s}", .{underline_code});
            std.debug.print("actual output:", .{});
            if (use_escape_codes) std.debug.print("{s}", .{reset_code});
            std.debug.print("\n", .{});
            std.debug.print("{s}", .{run_result.stdout});
        }
    }
    timer.finish(.backend_total, io);
    if (should_dump_time) {
        timer.print(use_escape_codes);
        std.debug.print(
            "spill decisions: before coloring={d}, after coloring={d}\n",
            .{ spills_before_color, spills_after_color },
        );
    }
}

fn writeArtifact(output_file: []const u8, contents: []const u8, io: std.Io) !void {
    const file = try std.Io.Dir.createFileAbsolute(io, output_file, .{});
    var file_buf: [1028]u8 = undefined;
    var file_writer: std.Io.File.Writer = .init(file, io, &file_buf);

    defer file.close(io);
    try file_writer.interface.writeAll(contents);
    try file_writer.interface.flush();
}

pub fn runCommand(alloc: std.mem.Allocator, io: std.Io, argv: []const []const u8) !std.process.RunResult {
    const result = try std.process.run(alloc, io, .{
        .argv = argv,
        .stdout_limit = .limited(1 << 20),
        .stderr_limit = .limited(16 << 20),
    });
    if (result.term != .exited or result.term.exited != 0) {
        std.debug.print(
            "command failed: {s}\nterm: {any}\nstdout:\n{s}\nstderr:\n{s}\n",
            .{ argv[0], result.term, result.stdout, result.stderr },
        );

        alloc.free(result.stdout);
        alloc.free(result.stderr);
        return error.CommandFailed;
    }
    return result;
}
