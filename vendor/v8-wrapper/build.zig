const std = @import("std");

const V8_VERSION: []const u8 = "15.8.62.87";
const V8_REVISION: []const u8 = "83c15b5eaa4150e2ea9151923c0cb917be0e5d2a";

pub fn build(b: *std.Build) !void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const is_debug = optimize == .debug;
    const symbol_level = b.option(u8, "symbol_level", "Symbol level") orelse if (is_debug) @as(u8, 1) else 0;
    const is_asan = b.option(bool, "is_asan", "Address sanitizer") orelse false;
    const is_tsan = b.option(bool, "is_tsan", "Thread sanitizer") orelse false;
    const sandbox = b.option(bool, "v8_enable_sandbox", "V8 sandbox") orelse false;
    const pointer_compression = b.option(bool, "v8_enable_pointer_compression", "V8 pointer compression") orelse true;

    var build_opts = b.addOptions();
    build_opts.addOption(
        bool,
        "inspector_subtype",
        b.option(bool, "inspector_subtype", "Export default valueSubtype and descriptionForValueSubtype") orelse true,
    );

    const cache_root = b.option([]const u8, "cache_root", "Root directory for V8 source cache") orelse ".lp-cache";
    const prebuilt_v8_path = b.option([]const u8, "prebuilt_v8_path", "Path to prebuilt libc_v8.a");
    const build_step = b.step("build-v8", "Build V8");
    const archive: std.Build.LazyPath = if (prebuilt_v8_path) |path| b.graph.cwdRelativePath(path) else blk: {
        const depot = b.dependency("depot_tools", .{});
        const profile = b.fmt("{s}_{s}_pc{d}_sb{d}_asan{d}_tsan{d}_sym{d}", .{
            if (is_debug) "debug" else "release", @tagName(target.result.cpu.arch),
            @intFromBool(pointer_compression), @intFromBool(sandbox), @intFromBool(is_asan), @intFromBool(is_tsan), symbol_level,
        });
        const archive_rel = b.fmt("{s}/v8-{s}-{s}/out/{s}/{s}/obj/zig/libc_v8.a", .{ cache_root, V8_VERSION, V8_REVISION[0..12], @tagName(target.result.os.tag), profile });
        const run = b.addSystemCommand(&.{"bash"});
        run.addFileArg(b.path("scripts/native-v8.sh"));
        run.addDirectoryArg(b.path(""));
        run.addDirectoryArg(depot.path(""));
        run.addArgs(&.{ cache_root, V8_VERSION, V8_REVISION, @tagName(target.result.os.tag), @tagName(target.result.cpu.arch), profile,
            b.fmt("{}", .{is_debug}), b.fmt("{d}", .{symbol_level}), b.fmt("{}", .{is_asan}), b.fmt("{}", .{is_tsan}), b.fmt("{}", .{sandbox}), b.fmt("{}", .{pointer_compression}) });
        run.setCwd(b.path(""));
        build_step.dependOn(&run.step);
        break :blk if (std.fs.path.isAbsolute(cache_root)) b.graph.cwdRelativePath(archive_rel) else b.path(archive_rel);
    };
    build_opts.step.dependOn(build_step);
    b.getInstallStep().dependOn(build_step);

    // Zig 0.17: translate the C header into an explicit module.
    const translated = b.addTranslateC(.{
        .root_source_file = b.path("src/binding.h"),
        .target = target,
        .optimize = optimize,
    });
    translated.addIncludePath(b.path("src"));
    const c_module = translated.createModule();

    // the module we export as a library
    const v8_module = b.addModule("v8", .{
        .root_source_file = b.path("src/v8.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .link_libcpp = true,
    });
    v8_module.addIncludePath(b.path("src"));
    v8_module.addImport("default_exports", build_opts.createModule());
    v8_module.addImport("v8_c", c_module);
    v8_module.addObjectFile(archive);

    switch (target.result.os.tag) {
        .macos => {
            v8_module.addSystemFrameworkPath(b.graph.cwdRelativePath("/System/Library/Frameworks"));
            v8_module.linkFramework("CoreFoundation", .{});
            // PartitionAlloc uses SecTask entitlement and code-signing APIs.
            v8_module.linkFramework("Security", .{});
        },
        else => {},
    }

    {
        const test_module = b.createModule(.{
            .root_source_file = b.path("src/test.zig"),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .link_libcpp = true,
        });

        // test
        const tests = b.addTest(.{
            .root_module = test_module,
        });
        tests.root_module.addImport("default_exports", build_opts.createModule());
        tests.root_module.addImport("v8_c", c_module);

        tests.root_module.addObjectFile(archive);
        tests.root_module.addIncludePath(b.path("src"));

        switch (target.result.os.tag) {
            .macos => {
                // v8 has a dependency, abseil-cpp, which, on Mac, uses CoreFoundation
                tests.root_module.addSystemFrameworkPath(b.graph.cwdRelativePath("/System/Library/Frameworks"));
                tests.root_module.linkFramework("CoreFoundation", .{});
                tests.root_module.linkFramework("Security", .{});
            },
            else => {},
        }

        const run_tests = b.addRunArtifact(tests);
        const tests_step = b.step("test", "Run unit tests");
        tests_step.dependOn(&run_tests.step);
    }
}

