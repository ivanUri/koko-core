//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public License
// along with this program.  If not, see <https://www.gnu.org/licenses/>.

const std = @import("std");
const builtin = @import("builtin");

const koko_version = std.SemanticVersion.parse(@import("build.zig.zon").version) catch unreachable;
// The build API and native bindings are validated against one Zig release.
const required_zig_version = std.SemanticVersion.parse(@import("build.zig.zon").minimum_zig_version) catch unreachable;

const Build = blk: {
    if (builtin.zig_version.order(required_zig_version) != .eq) {
        const message = std.fmt.comptimePrint(
            \\Unsupported Zig version for Koko:
            \\  current Zig version: {f}
            \\  required Zig version: {f}
            \\Select this version in your IDE or PATH, then retry.
        , .{ builtin.zig_version, required_zig_version });
        @compileError(message);
    } else {
        break :blk std.Build;
    }
};

pub fn build(b: *Build) !void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    const engine_only = b.option(bool, "engine-only", "Build the Zig engine embedder module without CLI targets") orelse false;
    const dev = b.option(bool, "dev", "Reuse release native dependencies while developing Zig Core") orelse false;
    const explicit_deps_optimize = b.option(std.lang.Optimize, "deps-optimize", "Optimization mode for V8 and native libraries (defaults to Core mode)");
    const persistent_cargo = b.option(bool, "persistent-cargo", "Reuse a persistent Cargo target directory (requires Node.js)") orelse dev;
    const test_filter = b.option([]const u8, "test-filter", "Compile and run only tests matching this substring, plus test setup/teardown");
    if (test_filter) |filter| {
        if (filter.len == 0 or std.mem.indexOfScalar(u8, filter, '#') != null) return error.InvalidCompileTestFilter;
    }
    const prebuilt_v8_path = b.option([]const u8, "prebuilt_v8_path", "Path to prebuilt libc_v8.a");
    const strict_prebuilt = b.option(bool, "strict-prebuilt-v8", "Require a matching hashed V8 ABI manifest for prebuilt archives (default when supplied)") orelse (prebuilt_v8_path != null);
    const snapshot_path = b.option([]const u8, "snapshot_path", "Path to v8 snapshot");
    const version = resolveVersion(b);
    // Zig 0.17 configurer reserves stdout for the serialized build graph.
    std.debug.print("Koko {f}\n", .{version});

    const version_string = b.fmt("{f}", .{version});
    const version_encoded = std.mem.replaceOwned(u8, b.allocator, version_string, "+", "%2B") catch @panic("OOM");

    var opts = b.addOptions();
    opts.addOption([]const u8, "version", version_string);
    opts.addOption([]const u8, "version_encoded", version_encoded);
    opts.addOption(?[]const u8, "snapshot_path", snapshot_path);
    opts.addOption(bool, "curl_impersonate", hasCurlImpersonate(b, target.result.os.tag));
    const strip_binaries = b.option(bool, "strip", "Strip debug symbols from koko binaries") orelse true;
    const enable_tsan = b.option(bool, "tsan", "Enable Thread Sanitizer") orelse false;
    const enable_asan = b.option(bool, "asan", "Enable Address Sanitizer") orelse false;
    const enable_csan = b.option(std.zig.SanitizeC, "csan", "Enable C Sanitizers");
    // Keep sanitizer configurations isolated from ordinary release artifacts.
    const deps_optimize = explicit_deps_optimize orelse if (dev and !enable_tsan and !enable_asan and enable_csan == null) .fast else optimize;
    const deps_step = b.step("deps", "Prepare V8, Rust and native library dependencies without linking Koko");
    const v8_enable_pointer_compression = b.option(
        bool,
        "v8_enable_pointer_compression",
        "Enable V8's per-isolate pointer-compression cage (lower heap pointer size, larger virtual address reservation)",
    ) orelse true;
    const v8_missing_shims = b.option(
        bool,
        "v8_missing_shims",
        "Compile Linux compatibility shims for V8 symbols absent from older prebuilt archives",
    ) orelse (prebuilt_v8_path != null);
    if (prebuilt_v8_path) |path| {
        // Strict verification handles downloaded archives and their sidecars.
        // The legacy GN path probe is only for non-strict source-tree archives.
        if (!strict_prebuilt) try validatePrebuiltV8Profile(b, path, v8_enable_pointer_compression);
    }
    opts.addOption(bool, "v8_enable_pointer_compression", v8_enable_pointer_compression);
    opts.addOption(bool, "v8_missing_shims", v8_missing_shims);
    if (strict_prebuilt) {
        const archive = prebuilt_v8_path orelse return error.StrictPrebuiltRequiresArchive;
        const verify = b.addSystemCommand(&.{"node"});
        verify.addFileArg(b.path("scripts/v8-prebuilt-profile.mjs"));
        verify.addArgs(&.{
            "verify",
            archive,
            snapshot_path orelse "-",
            @tagName(target.result.os.tag),
            @tagName(target.result.cpu.arch),
            legacyOptimizeName(deps_optimize),
            b.fmt("{}", .{v8_enable_pointer_compression}),
            b.fmt("{}", .{enable_asan}),
            b.fmt("{}", .{enable_tsan}),
        });
        opts.step.dependOn(&verify.step);
        deps_step.dependOn(&verify.step);
    }

    const koko_module = blk: {
        const mod = b.addModule(if (engine_only) "koko_engine" else "koko", .{
            .root_source_file = b.path(if (engine_only) "src/engine.zig" else "src/koko.zig"),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .link_libcpp = true,
            .sanitize_c = enable_csan,
            .sanitize_thread = enable_tsan,
        });
        if (!engine_only) mod.addImport("koko", mod); // legacy umbrella import only
        mod.addImport("build_config", opts.createModule());
        // The standalone Koko libraries are pinned in build.zig.zon and exposed
        // as leaf modules. The engine-only embedder reaches the shared runtime
        // WebIDL adapter and WebSocket protocol facade, so those two imports
        // must be available to both regular and embedder builds.
        {
            const koko_idl = b.dependency("koko_idl", .{ .target = target, .optimize = optimize });
            const koko_websocket = b.dependency("koko_websocket", .{ .target = target, .optimize = optimize });
            mod.addImport("koko_idl", koko_idl.module("koko_idl"));
            mod.addImport("websocket", koko_websocket.module("websocket"));
        }
        if (!engine_only) {
            const koko_markdown = b.dependency("koko_markdown", .{ .target = target, .optimize = optimize });
            const koko_mcp = b.dependency("koko_mcp", .{ .target = target, .optimize = optimize });
            mod.addImport("koko_markdown", koko_markdown.module("koko_markdown"));
            mod.addImport("mcp", koko_mcp.module("mcp"));
        }

        // Format check
        const fmt_step = b.step("fmt", "Check code formatting");
        const fmt = b.addFmt(.{
            .paths = b.pathList(&.{ "src", "build.zig", "build.zig.zon" }),
            .check = true,
        });
        fmt_step.dependOn(&fmt.step);

        // Set default behavior
        b.default_step.dependOn(fmt_step);

        try linkV8(b, mod, deps_optimize, deps_step, enable_asan, enable_tsan, v8_enable_pointer_compression, prebuilt_v8_path);
        try linkCurl(b, mod, deps_optimize, deps_step, enable_tsan);
        linkZlibModule(b, mod, deps_optimize, deps_step, enable_tsan);
        try linkLayout(b, mod, deps_optimize, deps_step, persistent_cargo);
        try linkWebRtc(b, mod, deps_optimize, deps_step, enable_tsan);
        try linkNghttp2ForKoko(b, mod, deps_optimize, deps_step, enable_tsan);
        if (target.result.os.tag == .macos) {
            mod.addSystemFrameworkPath(b.graph.cwdRelativePath("/System/Library/Frameworks"));
            mod.linkFramework("Foundation", .{});
            mod.linkFramework("CoreGraphics", .{});
            mod.linkFramework("CoreText", .{});
            mod.addCSourceFile(.{
                .file = b.path("vendor/canvas_text_macos.c"),
                .flags = &.{},
            });
        } else if (target.result.os.tag == .linux) {
            // The layout bridge resolves system fonts through fontconfig.
            mod.linkSystemLibrary("fontconfig", .{});

            // Koko V8 binding.cpp. Shims only; macOS / full V8 builds unchanged.
            if (v8_missing_shims and fileExists(b, "vendor/v8_missing_shims.c")) {
                mod.addCSourceFile(.{
                    .file = b.path("vendor/v8_missing_shims.c"),
                    .flags = &.{},
                });
            }
        }

        break :blk mod;
    };

    // The pinned standalone compiler is the canonical WebIDL front end for
    // Core integration. The gate compiles a representative fixture, generates
    // the native declaration surface, and compiles that generated Zig as an
    // independent artifact. Runtime registration remains deliberately
    // separate so this step cannot perturb the canonical ApiRegistry order.
    const webidl_check_step = b.step("webidl-check", "Compile Core WebIDL fixtures with the pinned koko-idl compiler");
    const webidl_bindings_check_step = b.step("webidl-bindings-check", "Generate and compile Core executable WebIDL bindings");
    const koko_idl = b.dependency("koko_idl", .{ .target = target, .optimize = optimize });
    const host_idl = b.dependency("koko_idl", .{ .target = b.graph.host, .optimize = optimize });
    const compiler = host_idl.artifact("koko-idl");
    const generate_bindings = b.addRunArtifact(compiler);
    generate_bindings.addArg("generate-bindings");
    generate_bindings.addArg("--runtime-import");
    generate_bindings.addArg("koko_idl_binding");
    generate_bindings.addFileArg(b.path("compatibility/fixtures/webidl/koko-idl-smoke.idl"));
    const generated_bindings = generate_bindings.addOutputFileArg("koko-idl-smoke.bindings.zig");
    const koko_idl_binding = b.createModule(.{
        .root_source_file = b.path("src/core/js/koko_idl_binding.zig"),
        .target = target,
        .optimize = optimize,
        .imports = &.{.{ .name = "koko_idl", .module = koko_idl.module("koko_idl") }},
    });
    const generated_module = b.createModule(.{
        .root_source_file = generated_bindings,
        .target = target,
        .optimize = optimize,
        .imports = &.{.{ .name = "koko_idl_binding", .module = koko_idl_binding }},
    });
    koko_module.addImport("koko_idl_generated", generated_module);

    if (!engine_only) {
        const check_fixture = b.addRunArtifact(compiler);
        check_fixture.addArg("check");
        check_fixture.addFileArg(b.path("compatibility/fixtures/webidl/koko-idl-smoke.idl"));
        webidl_check_step.dependOn(&check_fixture.step);

        // Zig lazily analyzes declarations. Execute a host-side ABI test
        // rather than merely compiling an unused generated library.
        const host_binding = b.createModule(.{
            .root_source_file = b.path("src/core/js/koko_idl_binding.zig"),
            .target = b.graph.host,
            .optimize = optimize,
            .imports = &.{.{ .name = "koko_idl", .module = host_idl.module("koko_idl") }},
        });
        const host_generated = b.createModule(.{
            .root_source_file = generated_bindings,
            .target = b.graph.host,
            .optimize = optimize,
            .imports = &.{.{ .name = "koko_idl_binding", .module = host_binding }},
        });
        const generated_check = b.addTest(.{
            .root_module = b.createModule(.{
                .root_source_file = b.path("compatibility/fixtures/webidl/generated_abi_test.zig"),
                .target = b.graph.host,
                .optimize = optimize,
                .imports = &.{
                    .{ .name = "generated", .module = host_generated },
                    .{ .name = "koko_idl", .module = host_idl.module("koko_idl") },
                },
            }),
        });
        generated_check.root_module.fuzz = false;
        webidl_bindings_check_step.dependOn(&b.addRunArtifact(generated_check).step);
    }

    // Keep the production WebIDL runtime capability executable in a small
    // V8-only test
    // artifact. This intentionally does not depend on koko_module, DOM, Page,
    // layout, networking, or the application facade: adapter conversion bugs
    // must be reproducible without booting the browser.
    const test_idl_step = b.step("test-idl", "Run the standalone production WebIDL runtime adapter tests");
    const idl_test_module = b.createModule(.{
        .root_source_file = b.path("src/webidl_idl_test.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .link_libcpp = true,
        .imports = &.{.{ .name = "koko_idl", .module = koko_idl.module("koko_idl") }},
    });
    try linkV8(b, idl_test_module, deps_optimize, deps_step, enable_asan, enable_tsan, v8_enable_pointer_compression, prebuilt_v8_path);
    const idl_tests = b.addTest(.{
        .root_module = idl_test_module,
        .use_llvm = true,
    });
    test_idl_step.dependOn(&b.addRunArtifact(idl_tests).step);

    linkSqlite(b, koko_module, deps_optimize, deps_step, enable_csan, enable_tsan);
    linkStbImageWrite(b, koko_module);
    try addCImportModules(b, koko_module, target, optimize);

    if (engine_only) {
        const smoke = b.addExecutable(.{
            .name = "koko-engine-smoke",
            .use_llvm = true,
            .root_module = b.createModule(.{
                .root_source_file = b.path("src/embedding/smoke.zig"),
                .target = target,
                .optimize = optimize,
                .strip = strip_binaries,
                .sanitize_c = enable_csan,
                .sanitize_thread = enable_tsan,
                .imports = &.{
                    .{ .name = "koko_engine", .module = koko_module },
                },
            }),
        });
        const install_smoke = b.addInstallArtifact(smoke, .{});
        b.getInstallStep().dependOn(&install_smoke.step);
        const engine_build = b.step("engine-build", "Compile and link the independent Zig embedder consumer");
        engine_build.dependOn(&install_smoke.step);
        const run = b.addSystemCommand(&.{"node"});
        run.addFileArg(b.path("scripts/engine-smoke.mjs"));
        run.addFileArg(smoke.getEmittedBin());
        const engine_test = b.step("engine-smoke", "Exercise the embedded engine against a local HTTP fixture");
        engine_test.dependOn(&run.step);
        return;
    }

    // Check compilation
    const check = b.step("check", "Check if koko compiles");
    check.dependOn(webidl_check_step);
    check.dependOn(webidl_bindings_check_step);

    const check_lib = b.addLibrary(.{
        .name = "koko_check",
        .root_module = koko_module,
    });
    check.dependOn(&check_lib.step);

    // Extras (snapshot_creator) are off the default install to
    // avoid paying for three exe compiles on every edit. Build explicitly
    // with `zig build extras`.
    const extras_step = b.step("extras", "Build snapshot_creator");

    {
        // browser
        const exe = b.addExecutable(.{
            .name = "koko",
            .use_llvm = true,
            .root_module = b.createModule(.{
                .root_source_file = b.path("src/adapters/cli/main.zig"),
                .target = target,
                .optimize = optimize,
                .strip = strip_binaries,
                .sanitize_c = enable_csan,
                .sanitize_thread = enable_tsan,
                .imports = &.{
                    .{ .name = "koko", .module = koko_module },
                },
            }),
        });
        const install_exe = b.addInstallArtifact(exe, .{});
        b.getInstallStep().dependOn(&install_exe.step);
        const dev_step = b.step("dev", "Build the Koko CLI (use -Ddev=true for shared release dependencies)");
        dev_step.dependOn(&install_exe.step);

        const exe_check = b.addLibrary(.{
            .name = "koko_exe_check",
            .root_module = exe.root_module,
        });
        check.dependOn(&exe_check.step);

        const run_cmd = b.addRunArtifact(exe);
        run_cmd.addPassthruArgs();
        const run_step = b.step("run", "Run the app");
        run_step.dependOn(&run_cmd.step);

        const version_info_step = b.step("version", "Print the resolved version information");
        const version_info_run = b.addRunArtifact(exe);
        version_info_run.addArg("version");
        version_info_step.dependOn(&version_info_run.step);

        // Browser runtime benchmark. Passing the emitted binary as a file
        // input guarantees that the runner cannot accidentally measure a
        // stale zig-out binary from a different optimization mode.
        const benchmark_run = b.addSystemCommand(&.{ "node", "bench/runner.mjs", "--koko-bin" });
        benchmark_run.addFileArg(exe.getEmittedBin());
        benchmark_run.addArgs(&.{ "--optimize", legacyOptimizeName(optimize) });
        benchmark_run.addPassthruArgs();
        const benchmark_step = b.step("benchmark", "Run deterministic browser runtime benchmarks");
        benchmark_step.dependOn(&benchmark_run.step);
    }

    {
        // snapshot creator
        const exe = b.addExecutable(.{
            .name = "koko-snapshot-creator",
            .use_llvm = true,
            .root_module = b.createModule(.{
                .root_source_file = b.path("src/main_snapshot_creator.zig"),
                .target = target,
                .optimize = optimize,
                .imports = &.{
                    .{ .name = "koko", .module = koko_module },
                },
            }),
        });
        extras_step.dependOn(&b.addInstallArtifact(exe, .{}).step);

        const exe_check = b.addLibrary(.{
            .name = "snapshot_creator_check",
            .root_module = exe.root_module,
        });
        check.dependOn(&exe_check.step);

        const run_cmd = b.addRunArtifact(exe);
        run_cmd.addPassthruArgs();
        const run_step = b.step("snapshot_creator", "Generate a v8 snapshot");
        run_step.dependOn(&run_cmd.step);
    }

    {
        // test
        const tests = b.addTest(.{
            .root_module = koko_module,
            .use_llvm = true,
            .test_runner = .{ .path = b.path("src/testing/test_runner.zig"), .mode = .simple },
            // Keep the custom runner lifecycle hooks and anonymous import tests.
            .filters = if (test_filter) |filter| &.{ filter, "tests:beforeAll", "tests:afterAll", ".test_" } else &.{},
        });
        const run_tests = b.addRunArtifact(tests);
        if (test_filter) |filter| run_tests.setEnvironmentVariable("TEST_FILTER", filter);
        const test_step = b.step("test", "Run unit tests");
        test_step.dependOn(&run_tests.step);
    }
}

fn linkV8(
    b: *Build,
    mod: *Build.Module,
    deps_optimize: std.lang.Optimize,
    deps_step: *Build.Step,
    is_asan: bool,
    is_tsan: bool,
    v8_enable_pointer_compression: bool,
    prebuilt_v8_path: ?[]const u8,
) !void {
    const target = mod.resolved_target.?;

    const dep = b.dependency("v8", .{
        .target = target,
        .optimize = deps_optimize,
        .is_asan = is_asan,
        .is_tsan = is_tsan,
        .inspector_subtype = false,
        .v8_enable_sandbox = is_tsan,
        .v8_enable_pointer_compression = v8_enable_pointer_compression,
        .cache_root = rootPath(b, ".koko-cache"),
        .prebuilt_v8_path = prebuilt_v8_path,
    });
    mod.addImport("v8", dep.module("v8"));
    deps_step.dependOn(dep.builder.getInstallStep());
}

const layout_inputs = [_][]const u8{
    "src/core/layout/Cargo.toml",
    "src/core/layout/Cargo.lock",
    "src/core/layout/build.rs",
    "src/core/layout/lib.rs",
    "src/core/layout/url_backend.rs",
    "src/core/layout/layout.h",
    "src/core/html5ever/lib.rs",
    "src/core/html5ever/sink.rs",
    "src/core/html5ever/types.rs",
    "src/core/stylo/lib.rs",
    "src/core/stylo/dom_adapter.rs",
    "src/core/stylo/stylist_store.rs",
    "src/core/stylo/sheet_delta.rs",
    "src/core/stylo/stylo.h",
    "src/core/stylo/parley_adapter.rs",
    "src/core/stylo/taffy_mapping.rs",
};

fn linkLayout(b: *Build, mod: *Build.Module, deps_optimize: std.lang.Optimize, deps_step: *Build.Step, persistent_cargo: bool) !void {
    const is_debug = deps_optimize == .debug;
    if (persistent_cargo) {
        const run = b.addSystemCommand(&.{"node"});
        run.addFileArg(b.path("scripts/build-layout-cache.mjs"));
        run.addArgs(&.{
            rootPath(b, "src/core/layout/Cargo.toml"),
            rootPath(b, ".koko-cache/cargo-layout"),
            if (is_debug) "dev" else "release",
            @tagName(mod.resolved_target.?.result.os.tag),
            @tagName(mod.resolved_target.?.result.cpu.arch),
            @tagName(mod.resolved_target.?.result.abi),
        });
        for (layout_inputs) |path| run.addFileInput(b.path(path));
        const archive = run.addOutputFileArg("libkoko_layout.a");
        // Cargo itself validates fingerprints, including compiler changes.
        // Always ask Cargo instead of trusting a stale outer Zig cache hit.
        run.has_side_effects = true;
        const layout_step = b.step("layout", "Build the Rust layout bridge with a persistent Cargo cache");
        layout_step.dependOn(&run.step);
        deps_step.dependOn(&run.step);
        mod.addObjectFile(archive);
        return;
    }

    const exec_cargo = b.addSystemCommand(&.{
        "cargo",                            "build",
        "--locked",                         "--profile",
        if (is_debug) "dev" else "release", "--manifest-path",
        "src/core/layout/Cargo.toml",
    });

    // Track all Rust bridge inputs so changes invalidate the single combined
    // archive instead of reusing stale output. Keeping these bridges in one
    // Cargo invocation avoids duplicate Rust runtime symbols at final link.
    for (layout_inputs) |path| exec_cargo.addFileInput(b.path(path));

    const out_dir = exec_cargo.addPrefixedOutputDirectoryArg("--target-dir=", "layout");
    const layout_step = b.step("layout", "Install the Taffy and Parley Rust layout bridge (requires cargo)");
    layout_step.dependOn(&exec_cargo.step);
    deps_step.dependOn(&exec_cargo.step);

    const obj = out_dir.path(b, if (is_debug) "debug" else "release").path(b, "libkoko_layout.a");
    mod.addObjectFile(obj);
}

fn linkSqlite(b: *Build, mod: *Build.Module, deps_optimize: std.lang.Optimize, deps_step: *Build.Step, enable_csan: ?std.zig.SanitizeC, is_tsan: bool) void {
    const dep = b.dependency("sqlite3", .{
        .target = mod.resolved_target.?,
        .optimize = deps_optimize,
    });

    const lib = dep.artifact("sqlite3");
    deps_step.dependOn(&lib.step);
    lib.root_module.sanitize_c = enable_csan;
    lib.root_module.sanitize_thread = is_tsan;

    const macros = [_]struct { []const u8, []const u8 }{
        .{ "SQLITE_DEFAULT_FILE_PERMISSIONS", "0600" },
        .{ "SQLITE_DEFAULT_MEMSTATUS", "0" },
        .{ "SQLITE_DEFAULT_WAL_SYNCHRONOUS", "1" },
        .{ "SQLITE_DQS", "0" },
        .{ "SQLITE_ENABLE_API_ARMOR", "1" },
        .{ "SQLITE_ENABLE_UNLOCK_NOTIFY", "1" },
        .{ "SQLITE_TEMP_STORE", "3" },
        .{ "SQLITE_THREADSAFE", "1" },
        .{ "SQLITE_UNTESTABLE", "1" },
        .{ "SQLITE_USE_ALLOCA", "1" },
        .{ "SQLITE_OMIT_AUTHORIZATION", "1" },
        .{ "SQLITE_OMIT_AUTOMATIC_INDEX", "1" },
        .{ "SQLITE_OMIT_AUTORESET", "1" },
        .{ "SQLITE_OMIT_AUTOVACUUM", "1" },
        .{ "SQLITE_OMIT_BETWEEN_OPTIMIZATION", "1" },
        .{ "SQLITE_OMIT_CASE_SENSITIVE_LIKE_PRAGMA", "1" },
        .{ "SQLITE_OMIT_COMPLETE", "1" },
        .{ "SQLITE_OMIT_DECLTYPE", "1" },
        .{ "SQLITE_OMIT_DEPRECATED", "1" },
        .{ "SQLITE_OMIT_DESERIALIZE", "1" },
        .{ "SQLITE_OMIT_GET_TABLE", "1" },
        .{ "SQLITE_OMIT_INCRBLOB", "1" },
        .{ "SQLITE_OMIT_JSON", "1" },
        .{ "SQLITE_OMIT_LIKE_OPTIMIZATION", "1" },
        .{ "SQLITE_OMIT_LOAD_EXTENSION", "1" },
        .{ "SQLITE_OMIT_PROGRESS_CALLBACK", "1" },
        .{ "SQLITE_OMIT_SHARED_CACHE", "1" },
        .{ "SQLITE_OMIT_TCL_VARIABLE", "1" },
        .{ "SQLITE_OMIT_TEMPDB", "1" },
        .{ "SQLITE_OMIT_TRACE", "1" },
        .{ "SQLITE_OMIT_UTF16", "1" },
        .{ "SQLITE_OMIT_XFER_OPT", "1" },
    };
    for (macros) |m| {
        lib.root_module.addCMacro(m[0], m[1]);
    }

    mod.linkLibrary(lib);
}

// macOS vendor layout (unchanged): dylib + static next to include/
const curl_impersonate_macos_lib = "vendor/curl-impersonate/libcurl-impersonate.a";
const curl_impersonate_macos_dylib = "vendor/curl-impersonate/libcurl-impersonate.dylib";
const curl_impersonate_macos_include = "vendor/curl-impersonate/include";
// Linux vendor layout (lexiforest prebuilt via scripts/fetch-linux-curl-impersonate.sh)
const curl_impersonate_linux_lib = "vendor/curl-impersonate/linux/libcurl-impersonate.a";
const curl_impersonate_linux_so = "vendor/curl-impersonate/linux/libcurl-impersonate.so";
const curl_impersonate_linux_include = "vendor/curl-impersonate/linux/include";

// Zig 0.17 removed Build.pathFromRoot. Keep root-relative paths explicit
// when passing them as strings to child processes or dependency options.
fn rootPath(b: *Build, rel: []const u8) []const u8 {
    return b.root.joinString(b.allocator, rel) catch @panic("OOM");
}

fn fileExists(b: *Build, rel: []const u8) bool {
    // Optional vendor files may not exist; registering missing paths as file
    // dependencies can fail configuration on Zig 0.17.1. Reconfigure instead.
    b.graph.poisonCache();
    b.root.access(b.graph.io, rel, .{}) catch return false;
    return true;
}

/// Validate a prebuilt V8 archive against the GN profile that produced it when
/// the archive is still inside a normal V8 `out/<os>/<profile>/obj/zig` tree.
///
/// A bare archive downloaded from a release has no portable metadata, so it is
/// intentionally not rejected here. The explicit build flag remains the source
/// of truth in that case, while source-built archives get an early mismatch
/// error instead of a late, difficult-to-diagnose snapshot/runtime failure.
fn validatePrebuiltV8Profile(b: *Build, archive_path: []const u8, expected_pointer_compression: bool) !void {
    var profile_dir = std.fs.path.dirname(archive_path) orelse {
        std.debug.print("warning: cannot inspect V8 profile for prebuilt archive '{s}'; pass -Dv8_enable_pointer_compression explicitly\n", .{archive_path});
        return;
    };
    profile_dir = std.fs.path.dirname(profile_dir) orelse return;
    profile_dir = std.fs.path.dirname(profile_dir) orelse return;
    const args_path = b.fmt("{s}/args.gn", .{profile_dir});
    const args = std.Io.Dir.cwd().readFileAlloc(b.graph.io, args_path, b.allocator, .limited(64 * 1024)) catch {
        std.debug.print("warning: no args.gn found beside prebuilt V8 archive '{s}'; pass -Dv8_enable_pointer_compression explicitly and pair the snapshot with the same profile\n", .{archive_path});
        return;
    };
    defer b.allocator.free(args);

    const expected = b.fmt("v8_enable_pointer_compression = {}", .{expected_pointer_compression});
    if (std.mem.indexOf(u8, args, expected) != null) return;

    const opposite = b.fmt("v8_enable_pointer_compression = {}", .{!expected_pointer_compression});
    if (std.mem.indexOf(u8, args, opposite) != null) {
        std.debug.print(
            "error: prebuilt V8 archive '{s}' was built with {s}, but Koko was configured with {s}; use the matching archive/snapshot or pass the matching -Dv8_enable_pointer_compression value\n",
            .{ archive_path, opposite, expected },
        );
        return error.PrebuiltV8ProfileMismatch;
    }

    std.debug.print("warning: args.gn beside prebuilt V8 archive '{s}' has no recognizable pointer-compression setting; pass the matching -Dv8_enable_pointer_compression value\n", .{archive_path});
}

/// True when this host OS has platform-matching curl-impersonate artifacts.
/// macOS and Linux trees are independent so a macOS .a never enables Linux impersonate.
fn hasCurlImpersonate(b: *Build, os: std.Target.Os.Tag) bool {
    return switch (os) {
        .macos => fileExists(b, curl_impersonate_macos_lib) or fileExists(b, curl_impersonate_macos_dylib),
        .linux => fileExists(b, curl_impersonate_linux_so) or fileExists(b, curl_impersonate_linux_lib),
        else => false,
    };
}

fn hasCurlImpersonateDylib(b: *Build) bool {
    return fileExists(b, curl_impersonate_macos_dylib);
}

fn linkCurlImpersonate(b: *Build, mod: *Build.Module, deps_optimize: std.lang.Optimize, deps_step: *Build.Step, is_tsan: bool) !void {
    const target = mod.resolved_target.?;
    const os = target.result.os.tag;
    const curl_dep = b.dependency("curl", .{});

    switch (os) {
        .macos => {
            // Prefer vendor impersonate headers (CURLOPT_IMPERSONATE, GREASE, ALPS, …).
            mod.addIncludePath(b.path(curl_impersonate_macos_include));
            mod.addIncludePath(curl_dep.path("include"));

            // Prefer dylib: linking the 29MB static archive into the V8 exe can SIGSEGV Zig's linker.
            if (hasCurlImpersonateDylib(b)) {
                mod.addLibraryPath(b.path("vendor/curl-impersonate"));
                mod.addRPath(b.path("vendor/curl-impersonate"));
                mod.linkSystemLibrary("curl-impersonate", .{});
            } else {
                mod.addObjectFile(b.path(curl_impersonate_macos_lib));
            }
            mod.addCSourceFile(.{
                .file = b.path("vendor/curl-impersonate/curl_ws_stub.c"),
                .flags = &.{"-DHAVE_CONFIG_H"},
            });
            mod.addIncludePath(curl_dep.path("lib"));

            const libidn2 = buildLibidn2(b, target, deps_optimize, is_tsan);
            mod.linkLibrary(libidn2);
            deps_step.dependOn(&libidn2.step);

            mod.linkSystemLibrary("iconv", .{});
            mod.linkSystemLibrary("icucore", .{});

            mod.addSystemFrameworkPath(b.graph.cwdRelativePath("/System/Library/Frameworks"));
            mod.linkFramework("CoreFoundation", .{});
            mod.linkFramework("CoreServices", .{});
            mod.linkFramework("SystemConfiguration", .{});
        },
        .linux => {
            // Prefer linux/include when present; fall back to macOS vendor headers (same API surface).
            if (fileExists(b, curl_impersonate_linux_include ++ "/curl/curl.h")) {
                mod.addIncludePath(b.path(curl_impersonate_linux_include));
            } else {
                mod.addIncludePath(b.path(curl_impersonate_macos_include));
            }
            mod.addIncludePath(curl_dep.path("include"));

            // Prefer shared lib (prebuilt ELF). Static .a is huge and slower to link.
            if (fileExists(b, curl_impersonate_linux_so)) {
                mod.addLibraryPath(b.path("vendor/curl-impersonate/linux"));
                mod.addRPath(b.path("vendor/curl-impersonate/linux"));
                mod.linkSystemLibrary("curl-impersonate", .{});
            } else {
                mod.addObjectFile(b.path(curl_impersonate_linux_lib));
            }
            mod.linkSystemLibrary("pthread", .{});
            mod.linkSystemLibrary("dl", .{});
            mod.linkSystemLibrary("m", .{});

            const libidn2 = buildLibidn2(b, target, deps_optimize, is_tsan);
            mod.linkLibrary(libidn2);
            deps_step.dependOn(&libidn2.step);
        },
        else => return error.CurlImpersonateUnsupportedOs,
    }
}

fn linkCurl(b: *Build, mod: *Build.Module, deps_optimize: std.lang.Optimize, deps_step: *Build.Step, is_tsan: bool) !void {
    const target = mod.resolved_target.?;

    // Platform-native curl-impersonate when artifacts exist; macOS path is identical to before.
    if (hasCurlImpersonate(b, target.result.os.tag)) {
        return linkCurlImpersonate(b, mod, deps_optimize, deps_step, is_tsan);
    }

    const curl = buildCurl(b, target, deps_optimize, is_tsan);
    mod.linkLibrary(curl);
    deps_step.dependOn(&curl.step);

    const zlib = buildZlib(b, target, deps_optimize, is_tsan);
    curl.root_module.linkLibrary(zlib);
    deps_step.dependOn(&zlib.step);

    const brotli = buildBrotli(b, target, deps_optimize, is_tsan);
    for (brotli) |lib| {
        curl.root_module.linkLibrary(lib);
        deps_step.dependOn(&lib.step);
    }

    const nghttp2 = buildNghttp2(b, target, deps_optimize, is_tsan);
    curl.root_module.linkLibrary(nghttp2);
    deps_step.dependOn(&nghttp2.step);

    const boringssl = buildBoringSsl(b, target, deps_optimize);
    for (boringssl) |lib| {
        curl.root_module.linkLibrary(lib);
        deps_step.dependOn(&lib.step);
    }

    const libidn2 = buildLibidn2(b, target, deps_optimize, is_tsan);
    curl.root_module.linkLibrary(libidn2);
    // Also expose libidn2 to the consuming module so src/sys/idna.zig's
    // @cImport of <idn2.h> resolves. Without this, koko_module only
    // sees idn2.h transitively if a system libidn2 happens to be installed.
    mod.linkLibrary(libidn2);
    deps_step.dependOn(&libidn2.step);

    switch (target.result.os.tag) {
        .macos => {
            // needed for proxying on mac
            mod.addSystemFrameworkPath(b.graph.cwdRelativePath("/System/Library/Frameworks"));
            mod.linkFramework("CoreFoundation", .{});
            mod.linkFramework("SystemConfiguration", .{});
        },
        else => {},
    }
}

fn linkZlibModule(b: *Build, mod: *Build.Module, deps_optimize: std.lang.Optimize, deps_step: *Build.Step, is_tsan: bool) void {
    const zlib = buildZlib(b, mod.resolved_target.?, deps_optimize, is_tsan);
    mod.linkLibrary(zlib);
    deps_step.dependOn(&zlib.step);
    mod.addIncludePath(b.dependency("zlib", .{}).path(""));
}

fn buildZlib(b: *Build, target: Build.ResolvedTarget, optimize: std.lang.Optimize, is_tsan: bool) *Build.Step.Compile {
    const dep = b.dependency("zlib", .{});

    const mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .sanitize_thread = is_tsan,
    });

    const lib = b.addLibrary(.{ .name = "z", .root_module = mod });
    lib.installHeadersDirectory(dep.path(""), "", .{});
    lib.root_module.addCSourceFiles(.{
        .root = dep.path(""),
        .flags = &.{
            "-DHAVE_SYS_TYPES_H",
            "-DHAVE_STDINT_H",
            "-DHAVE_STDDEF_H",
            "-DHAVE_UNISTD_H",
        },
        .files = &.{
            "adler32.c", "compress.c", "crc32.c",
            "deflate.c", "gzclose.c",  "gzlib.c",
            "gzread.c",  "gzwrite.c",  "infback.c",
            "inffast.c", "inflate.c",  "inftrees.c",
            "trees.c",   "uncompr.c",  "zutil.c",
        },
    });

    return lib;
}

fn buildBrotli(b: *Build, target: Build.ResolvedTarget, optimize: std.lang.Optimize, is_tsan: bool) [3]*Build.Step.Compile {
    const dep = b.dependency("brotli", .{});

    const mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .sanitize_thread = is_tsan,
    });
    mod.addIncludePath(dep.path("c/include"));

    const brotlicmn = b.addLibrary(.{ .name = "brotlicommon", .root_module = mod });
    const brotlidec = b.addLibrary(.{ .name = "brotlidec", .root_module = mod });
    const brotlienc = b.addLibrary(.{ .name = "brotlienc", .root_module = mod });

    brotlicmn.installHeadersDirectory(dep.path("c/include/brotli"), "brotli", .{});
    brotlicmn.root_module.addCSourceFiles(.{
        .root = dep.path("c/common"),
        .files = &.{
            "transform.c",  "shared_dictionary.c", "platform.c",
            "dictionary.c", "context.c",           "constants.c",
        },
    });
    brotlidec.root_module.addCSourceFiles(.{
        .root = dep.path("c/dec"),
        .files = &.{
            "bit_reader.c", "decode.c", "huffman.c",
            "prefix.c",     "state.c",  "static_init.c",
        },
    });
    brotlienc.root_module.addCSourceFiles(.{
        .root = dep.path("c/enc"),
        .files = &.{
            "backward_references.c",        "backward_references_hq.c", "bit_cost.c",
            "block_splitter.c",             "brotli_bit_stream.c",      "cluster.c",
            "command.c",                    "compound_dictionary.c",    "compress_fragment.c",
            "compress_fragment_two_pass.c", "dictionary_hash.c",        "encode.c",
            "encoder_dict.c",               "entropy_encode.c",         "fast_log.c",
            "histogram.c",                  "literal_cost.c",           "memory.c",
            "metablock.c",                  "static_dict.c",            "static_dict_lut.c",
            "static_init.c",                "utf8_util.c",
        },
    });

    return .{ brotlicmn, brotlidec, brotlienc };
}

fn buildBoringSsl(b: *Build, target: Build.ResolvedTarget, optimize: std.lang.Optimize) [2]*Build.Step.Compile {
    const dep = b.dependency("boringssl-zig", .{
        .target = target,
        .optimize = optimize,
        .force_pic = true,
    });

    const ssl = dep.artifact("ssl");
    ssl.bundle_ubsan_rt = false;

    const crypto = dep.artifact("crypto");
    crypto.bundle_ubsan_rt = false;

    return .{ ssl, crypto };
}

fn buildNghttp2(b: *Build, target: Build.ResolvedTarget, optimize: std.lang.Optimize, is_tsan: bool) *Build.Step.Compile {
    const dep = b.dependency("nghttp2", .{});

    const mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .sanitize_thread = is_tsan,
    });
    mod.addIncludePath(dep.path("lib/includes"));

    const config = b.addConfigHeader(.{
        .include_path = "nghttp2ver.h",
        .style = .{ .cmake = dep.path("lib/includes/nghttp2/nghttp2ver.h.in") },
    }, .{
        .PACKAGE_VERSION = "1.68.90",
        .PACKAGE_VERSION_NUM = 0x016890,
    });
    mod.addConfigHeader(config);

    const lib = b.addLibrary(.{ .name = "nghttp2", .root_module = mod });

    lib.installConfigHeader(config);
    lib.installHeadersDirectory(dep.path("lib/includes/nghttp2"), "nghttp2", .{});
    lib.root_module.addCSourceFiles(.{
        .root = dep.path("lib"),
        .flags = &.{
            "-DNGHTTP2_STATICLIB",
            "-DHAVE_TIME_H",
            "-DHAVE_ARPA_INET_H",
            "-DHAVE_NETINET_IN_H",
        },
        .files = &.{
            "sfparse.c",                 "nghttp2_alpn.c",   "nghttp2_buf.c",
            "nghttp2_callbacks.c",       "nghttp2_debug.c",  "nghttp2_extpri.c",
            "nghttp2_frame.c",           "nghttp2_hd.c",     "nghttp2_hd_huffman.c",
            "nghttp2_hd_huffman_data.c", "nghttp2_helper.c", "nghttp2_http.c",
            "nghttp2_map.c",             "nghttp2_mem.c",    "nghttp2_option.c",
            "nghttp2_outbound_item.c",   "nghttp2_pq.c",     "nghttp2_priority_spec.c",
            "nghttp2_queue.c",           "nghttp2_rcbuf.c",  "nghttp2_session.c",
            "nghttp2_stream.c",          "nghttp2_submit.c", "nghttp2_version.c",
            "nghttp2_ratelim.c",         "nghttp2_time.c",
        },
    });

    return lib;
}

fn linkNghttp2ForKoko(b: *Build, mod: *Build.Module, deps_optimize: std.lang.Optimize, deps_step: *Build.Step, is_tsan: bool) !void {
    const target = mod.resolved_target.?;
    const optimize = deps_optimize;
    const nghttp2 = buildNghttp2(b, target, optimize, is_tsan);
    mod.linkLibrary(nghttp2);
    deps_step.dependOn(&nghttp2.step);
    const dep = b.dependency("nghttp2", .{});
    mod.addIncludePath(dep.path("lib/includes"));
}

fn buildLibidn2(
    b: *Build,
    target: Build.ResolvedTarget,
    optimize: std.lang.Optimize,
    is_tsan: bool,
) *Build.Step.Compile {
    const dep = b.dependency("libidn2", .{});

    const os = target.result.os.tag;
    const is_darwin = os.isDarwin();

    const mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .sanitize_thread = is_tsan,
    });

    // libidn2's autoconf+gnulib stack expects a config.h with hundreds of
    // HAVE_*/_GL_ATTRIBUTE_* defines — including ~800 lines of attribute-
    // detection macros emitted from gnulib-common.m4 via AH_VERBATIM. We
    // vendor a single autoconf-generated config.h rather than try to
    // reproduce that machinery in the Zig build system.
    mod.addIncludePath(b.path("vendor/libidn2"));

    // Substitute the gnulib-style .in.h templates. All @VAR@ in them are
    // either DLL-visibility markers (empty for static POSIX) or
    // HAVE_UNISTRING_WOE32DLL_H (0).
    inline for (.{ "unitypes", "unistr", "uniconv", "unictype", "uninorm" }) |name| {
        mod.addConfigHeader(renderUnistringHeader(b, dep, name));
    }

    mod.addIncludePath(dep.path("lib"));
    mod.addIncludePath(dep.path("unistring"));
    // gl/ holds gnulib helpers — only malloca and version-etc headers are
    // referenced from the sources we compile; we don't need the full gl/ shim
    // layer (system header replacements).
    mod.addIncludePath(dep.path("gl"));

    const lib = b.addLibrary(.{ .name = "idn2", .root_module = mod });
    lib.installHeader(dep.path("lib/idn2.h"), "idn2.h");

    if (is_darwin) {
        // unistring's striconveh.c calls real iconv_*, which on macOS lives
        // in libiconv (separate from libSystem). On glibc Linux iconv is in
        // libc itself; on musl it would also need a separate -liconv.
        mod.linkSystemLibrary("iconv", .{});

        // libidn2's lib/lookup.c calls strchrnul() without including
        // <string.h>; the prototype is declared in vendor/libidn2/config.h
        // alongside the existing strverscmp shim. macOS libc lacked the
        // symbol entirely before 15.4 — provide it here so the link
        // succeeds. Mirrors how gl/strverscmp.c is wired up below.
        lib.root_module.addCSourceFile(.{
            .file = b.path("vendor/libidn2/darwin/strchrnul.c"),
            .flags = &.{},
        });
    }

    lib.root_module.addCSourceFiles(.{
        .root = dep.path("lib"),
        .flags = &.{ "-DHAVE_CONFIG_H", "-DIDN2_STATIC" },
        .files = &.{
            "bidi.c",     "context.c",  "data.c",   "decode.c",
            "error.c",    "free.c",     "idna.c",   "lookup.c",
            "punycode.c", "register.c", "tables.c", "tr46map.c",
            "version.c",
        },
    });
    lib.root_module.addCSourceFiles(.{
        .root = dep.path("gl"),
        .flags = &.{"-DHAVE_CONFIG_H"},
        // malloca.c provides striconveha's stack-or-heap allocator; strverscmp
        // is a glibc extension absent on macOS that lib/version.c needs.
        .files = &.{ "malloca.c", "strverscmp.c" },
    });
    lib.root_module.addCSourceFiles(.{
        .root = dep.path("unistring"),
        .flags = &.{"-DHAVE_CONFIG_H"},
        .files = &.{
            "c-ctype.c",                    "c-strcasecmp.c",                    "c-strncasecmp.c",
            "free.c",                       "iconv.c",                           "iconv_close.c",
            "iconv_open.c",                 "localcharset.c",                    "stdlib.c",
            "striconveh.c",                 "striconveha.c",                     "unistd.c",
            "uniconv/u8-conv-from-enc.c",   "uniconv/u8-strconv-from-enc.c",     "uniconv/u8-strconv-from-locale.c",
            "uniconv/u8-strconv-to-enc.c",  "uniconv/u8-strconv-to-locale.c",    "unictype/bidi_of.c",
            "unictype/categ_M.c",           "unictype/categ_none.c",             "unictype/categ_of.c",
            "unictype/categ_test.c",        "unictype/combiningclass.c",         "unictype/joiningtype_of.c",
            "unictype/scripts.c",           "uninorm/canonical-decomposition.c", "uninorm/composition.c",
            "uninorm/decompose-internal.c", "uninorm/decomposition-table.c",     "uninorm/nfc.c",
            "uninorm/nfd.c",                "uninorm/u32-normalize.c",           "unistr/u32-cmp.c",
            "unistr/u32-cpy-alloc.c",       "unistr/u32-cpy.c",                  "unistr/u32-mbtouc-unsafe.c",
            "unistr/u32-strlen.c",          "unistr/u32-to-u8.c",                "unistr/u32-uctomb.c",
            "unistr/u8-check.c",            "unistr/u8-mblen.c",                 "unistr/u8-mbtouc.c",
            "unistr/u8-mbtouc-aux.c",       "unistr/u8-mbtouc-unsafe.c",         "unistr/u8-mbtouc-unsafe-aux.c",
            "unistr/u8-mbtoucr.c",          "unistr/u8-prev.c",                  "unistr/u8-strlen.c",
            "unistr/u8-to-u32.c",           "unistr/u8-uctomb.c",                "unistr/u8-uctomb-aux.c",
        },
    });

    return lib;
}

/// Process one of unistring's `.in.h` template headers into a real `.h`.
/// All `@VAR@` substitutions in these headers are either DLL-visibility markers
/// (empty for static POSIX builds) or `HAVE_UNISTRING_WOE32DLL_H` (0).
fn renderUnistringHeader(b: *Build, dep: *Build.Dependency, name: []const u8) *Build.Step.ConfigHeader {
    const in_rel = b.fmt("unistring/{s}.in.h", .{name});
    const out_name = b.fmt("{s}.h", .{name});
    const lazy = dep.path(in_rel);
    // The source package is already resolved; LazyPath itself stays deferred.
    b.dependOnFileContents(lazy);
    const file = dep.builder.root.openFile(b.graph.io, in_rel, .{}) catch |e| {
        std.debug.panic("openFile {s}: {s}", .{ in_rel, @errorName(e) });
    };
    defer file.close(b.graph.io);
    var file_reader = file.readerStreaming(b.graph.io, &.{});
    const contents = file_reader.interface.allocRemaining(b.allocator, .limited(4 << 20)) catch @panic("OOM");

    const ch = b.addConfigHeader(.{
        .include_path = out_name,
        .style = .{ .autoconf_at = lazy },
    }, .{});

    var seen = std.StringHashMap(void).init(b.allocator);
    var i: usize = 0;
    while (std.mem.indexOfScalarPos(u8, contents, i, '@')) |s| {
        const a = s + 1;
        const e = std.mem.indexOfScalarPos(u8, contents, a, '@') orelse break;
        const var_name = contents[a..e];
        if (!isAtConfigName(var_name)) {
            // Stray '@' (e.g. an email address in a comment); advance past it
            // alone so we don't mis-pair with a later '@'.
            i = s + 1;
            continue;
        }
        const owned = b.allocator.dupe(u8, var_name) catch @panic("OOM");
        const gop = seen.getOrPut(owned) catch @panic("OOM");
        if (!gop.found_existing) {
            if (std.mem.eql(u8, var_name, "HAVE_UNISTRING_WOE32DLL_H")) {
                ch.addValue(owned, c_int, 0);
            } else {
                ch.addValue(owned, []const u8, "");
            }
        }
        i = e + 1;
    }
    return ch;
}

fn isAtConfigName(s: []const u8) bool {
    if (s.len == 0) return false;
    for (s, 0..) |c, idx| {
        const ok = switch (c) {
            'A'...'Z', '_' => true,
            '0'...'9' => idx > 0,
            else => false,
        };
        if (!ok) return false;
    }
    return true;
}

fn buildCurl(
    b: *Build,
    target: Build.ResolvedTarget,
    optimize: std.lang.Optimize,
    is_tsan: bool,
) *Build.Step.Compile {
    const dep = b.dependency("curl", .{});

    const mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .sanitize_thread = is_tsan,
    });
    mod.addIncludePath(dep.path("lib"));
    mod.addIncludePath(dep.path("include"));

    const os = target.result.os.tag;
    const abi = target.result.abi;

    const is_gnu = abi.isGnu();
    const is_ios = os == .ios;
    const is_android = abi.isAndroid();
    const is_linux = os == .linux;
    const is_darwin = os.isDarwin();
    const is_windows = os == .windows;
    const is_netbsd = os == .netbsd;
    const is_openbsd = os == .openbsd;
    const is_freebsd = os == .freebsd;

    const byte_size = struct {
        fn it(b2: *std.Build, target2: Build.ResolvedTarget, name: []const u8, comptime ctype: std.Target.CType) []const u8 {
            const size = target2.result.cTypeByteSize(ctype) orelse
                std.debug.panic("unsupported C type size: {s} on {s}", .{ @tagName(ctype), @tagName(target2.result.cpu.arch) });
            return std.fmt.allocPrint(b2.allocator, "#define SIZEOF_{s} {d}", .{ name, size }) catch @panic("OOM");
        }
    }.it;

    const config = .{
        .HAVE_LIBZ = true,
        .HAVE_BROTLI = true,
        .USE_NGHTTP2 = true,

        .USE_OPENSSL = true,
        .OPENSSL_IS_BORINGSSL = true,
        .CURL_CA_PATH = null,
        .CURL_CA_BUNDLE = null,
        .CURL_CA_FALLBACK = false,
        .CURL_CA_SEARCH_SAFE = false,
        .CURL_DEFAULT_SSL_BACKEND = "openssl",

        .CURL_DISABLE_AWS = true,
        .CURL_DISABLE_DICT = true,
        .CURL_DISABLE_DOH = true,
        .CURL_DISABLE_FILE = true,
        .CURL_DISABLE_FTP = true,
        .CURL_DISABLE_GOPHER = true,
        .CURL_DISABLE_KERBEROS_AUTH = true,
        .CURL_DISABLE_IMAP = true,
        .CURL_DISABLE_IPFS = true,
        .CURL_DISABLE_LDAP = true,
        .CURL_DISABLE_LDAPS = true,
        .CURL_DISABLE_MQTT = true,
        .CURL_DISABLE_NTLM = true,
        .CURL_DISABLE_PROGRESS_METER = true,
        .CURL_DISABLE_POP3 = true,
        .CURL_DISABLE_RTSP = true,
        .CURL_DISABLE_SMB = true,
        .CURL_DISABLE_SMTP = true,
        .CURL_DISABLE_TELNET = true,
        .CURL_DISABLE_TFTP = true,
        .CURL_DISABLE_WEBSOCKETS = false, // Enable WebSocket support

        .ssize_t = null,
        ._FILE_OFFSET_BITS = 64,

        .USE_IPV6 = true,
        // Route IDN hostnames through libidn2 (vendored, see buildLibidn2).
        // Without this, libcurl ships UTF-8 host bytes to SNI/cert validation
        // and breaks for non-ASCII hostnames like räksmörgås.se.
        .HAVE_LIBIDN2 = true,
        .HAVE_IDN2_H = true,
        .CURL_OS = switch (os) {
            .linux => if (is_android) "\"android\"" else "\"linux\"",
            else => std.fmt.allocPrint(b.allocator, "\"{s}\"", .{@tagName(os)}) catch @panic("OOM"),
        },

        // Adjusts the sizes of variables
        .SIZEOF_INT_CODE = byte_size(b, target, "INT", .int),
        .SIZEOF_LONG_CODE = byte_size(b, target, "LONG", .long),
        .SIZEOF_LONG_LONG_CODE = byte_size(b, target, "LONG_LONG", .longlong),

        .SIZEOF_OFF_T_CODE = byte_size(b, target, "OFF_T", .longlong),
        .SIZEOF_CURL_OFF_T_CODE = byte_size(b, target, "CURL_OFF_T", .longlong),
        .SIZEOF_CURL_SOCKET_T_CODE = byte_size(b, target, "CURL_SOCKET_T", .int),

        .SIZEOF_SIZE_T_CODE = byte_size(b, target, "SIZE_T", .longlong),
        .SIZEOF_TIME_T_CODE = byte_size(b, target, "TIME_T", .longlong),

        // headers availability
        .HAVE_ARPA_INET_H = !is_windows,
        .HAVE_DIRENT_H = true,
        .HAVE_FCNTL_H = true,
        .HAVE_IFADDRS_H = !is_windows,
        .HAVE_IO_H = is_windows,
        .HAVE_LIBGEN_H = true,
        .HAVE_LINUX_TCP_H = is_linux and is_gnu,
        .HAVE_LOCALE_H = true,
        .HAVE_NETDB_H = !is_windows,
        .HAVE_NETINET_IN6_H = is_android,
        .HAVE_NETINET_IN_H = !is_windows,
        .HAVE_NETINET_TCP_H = !is_windows,
        .HAVE_NETINET_UDP_H = !is_windows,
        .HAVE_NET_IF_H = !is_windows,
        .HAVE_POLL_H = !is_windows,
        .HAVE_PWD_H = !is_windows,
        .HAVE_STDATOMIC_H = true,
        .HAVE_STDBOOL_H = true,
        .HAVE_STDDEF_H = true,
        .HAVE_STDINT_H = true,
        .HAVE_STRINGS_H = true,
        .HAVE_STROPTS_H = false,
        .HAVE_SYS_EVENTFD_H = is_linux or is_freebsd or is_netbsd,
        .HAVE_SYS_FILIO_H = !is_linux and !is_windows,
        .HAVE_SYS_IOCTL_H = !is_windows,
        .HAVE_SYS_PARAM_H = true,
        .HAVE_SYS_POLL_H = !is_windows,
        .HAVE_SYS_RESOURCE_H = !is_windows,
        .HAVE_SYS_SELECT_H = !is_windows,
        .HAVE_SYS_SOCKIO_H = !is_linux and !is_windows,
        .HAVE_SYS_TYPES_H = true,
        .HAVE_SYS_UN_H = !is_windows,
        .HAVE_SYS_UTIME_H = is_windows,
        .HAVE_TERMIOS_H = !is_windows,
        .HAVE_TERMIO_H = is_linux,
        .HAVE_UNISTD_H = true,
        .HAVE_UTIME_H = true,
        .STDC_HEADERS = true,

        // general environment
        .CURL_KRB5_VERSION = null,
        .HAVE_ALARM = !is_windows,
        .HAVE_ARC4RANDOM = is_android,
        .HAVE_ATOMIC = true,
        .HAVE_BOOL_T = true,
        .HAVE_BUILTIN_AVAILABLE = true,
        .HAVE_CLOCK_GETTIME_MONOTONIC = !is_darwin and !is_windows,
        .HAVE_CLOCK_GETTIME_MONOTONIC_RAW = is_linux,
        .HAVE_FILE_OFFSET_BITS = true,
        .HAVE_GETEUID = !is_windows,
        .HAVE_GETPPID = !is_windows,
        .HAVE_GETTIMEOFDAY = true,
        .HAVE_GLIBC_STRERROR_R = is_gnu,
        .HAVE_GMTIME_R = !is_windows,
        .HAVE_LOCALTIME_R = !is_windows,
        .HAVE_LONGLONG = !is_windows,
        .HAVE_MACH_ABSOLUTE_TIME = is_darwin,
        .HAVE_MEMRCHR = !is_darwin and !is_windows,
        .HAVE_POSIX_STRERROR_R = !is_gnu and !is_windows,
        .HAVE_PTHREAD_H = !is_windows,
        .HAVE_SETLOCALE = true,
        .HAVE_SETRLIMIT = !is_windows,
        .HAVE_SIGACTION = !is_windows,
        .HAVE_SIGINTERRUPT = !is_windows,
        .HAVE_SIGNAL = true,
        .HAVE_SIGSETJMP = !is_windows,
        .HAVE_SIZEOF_SA_FAMILY_T = false,
        .HAVE_SIZEOF_SUSECONDS_T = false,
        .HAVE_SNPRINTF = true,
        .HAVE_STRCASECMP = !is_windows,
        .HAVE_STRCMPI = false,
        .HAVE_STRDUP = true,
        .HAVE_STRERROR_R = !is_windows,
        .HAVE_STRICMP = false,
        .HAVE_STRUCT_TIMEVAL = true,
        .HAVE_TIME_T_UNSIGNED = false,
        .HAVE_UTIME = true,
        .HAVE_UTIMES = !is_windows,
        .HAVE_WRITABLE_ARGV = !is_windows,
        .HAVE__SETMODE = is_windows,
        .USE_THREADS_POSIX = !is_windows,

        // filesystem, network
        .HAVE_ACCEPT4 = is_linux or is_freebsd or is_netbsd or is_openbsd,
        .HAVE_BASENAME = true,
        .HAVE_CLOSESOCKET = is_windows,
        .HAVE_DECL_FSEEKO = !is_windows,
        .HAVE_EVENTFD = is_linux or is_freebsd or is_netbsd,
        .HAVE_FCNTL = !is_windows,
        .HAVE_FCNTL_O_NONBLOCK = !is_windows,
        .HAVE_FNMATCH = !is_windows,
        .HAVE_FREEADDRINFO = true,
        .HAVE_FSEEKO = !is_windows,
        .HAVE_FSETXATTR = is_darwin or is_linux or is_netbsd,
        .HAVE_FSETXATTR_5 = is_linux or is_netbsd,
        .HAVE_FSETXATTR_6 = is_darwin,
        .HAVE_FTRUNCATE = true,
        .HAVE_GETADDRINFO = true,
        .HAVE_GETADDRINFO_THREADSAFE = is_linux or is_freebsd or is_netbsd,
        .HAVE_GETHOSTBYNAME_R = is_linux or is_freebsd,
        .HAVE_GETHOSTBYNAME_R_3 = false,
        .HAVE_GETHOSTBYNAME_R_3_REENTRANT = false,
        .HAVE_GETHOSTBYNAME_R_5 = false,
        .HAVE_GETHOSTBYNAME_R_5_REENTRANT = false,
        .HAVE_GETHOSTBYNAME_R_6 = is_linux,
        .HAVE_GETHOSTBYNAME_R_6_REENTRANT = is_linux,
        .HAVE_GETHOSTNAME = true,
        .HAVE_GETIFADDRS = if (is_windows) false else !is_android or target.result.os.versionRange().linux.android >= 24,
        .HAVE_GETPASS_R = is_netbsd,
        .HAVE_GETPEERNAME = true,
        .HAVE_GETPWUID = !is_windows,
        .HAVE_GETPWUID_R = !is_windows,
        .HAVE_GETRLIMIT = !is_windows,
        .HAVE_GETSOCKNAME = true,
        .HAVE_IF_NAMETOINDEX = !is_windows,
        .HAVE_INET_NTOP = !is_windows,
        .HAVE_INET_PTON = !is_windows,
        .HAVE_IOCTLSOCKET = is_windows,
        .HAVE_IOCTLSOCKET_CAMEL = false,
        .HAVE_IOCTLSOCKET_CAMEL_FIONBIO = false,
        .HAVE_IOCTLSOCKET_FIONBIO = is_windows,
        .HAVE_IOCTL_FIONBIO = !is_windows,
        .HAVE_IOCTL_SIOCGIFADDR = !is_windows,
        .HAVE_MSG_NOSIGNAL = !is_windows,
        .HAVE_OPENDIR = true,
        .HAVE_PIPE = !is_windows,
        .HAVE_PIPE2 = is_linux or is_freebsd or is_netbsd or is_openbsd,
        .HAVE_POLL = !is_windows,
        .HAVE_REALPATH = !is_windows,
        .HAVE_RECV = true,
        .HAVE_SA_FAMILY_T = !is_windows,
        .HAVE_SCHED_YIELD = !is_windows,
        .HAVE_SELECT = true,
        .HAVE_SEND = true,
        .HAVE_SENDMMSG = !is_darwin and !is_windows,
        .HAVE_SENDMSG = !is_windows,
        .HAVE_SETMODE = !is_linux,
        .HAVE_SETSOCKOPT_SO_NONBLOCK = false,
        .HAVE_SOCKADDR_IN6_SIN6_ADDR = !is_windows,
        .HAVE_SOCKADDR_IN6_SIN6_SCOPE_ID = true,
        .HAVE_SOCKET = true,
        .HAVE_SOCKETPAIR = !is_windows,
        .HAVE_STRUCT_SOCKADDR_STORAGE = true,
        .HAVE_SUSECONDS_T = is_android or is_ios,
        .USE_UNIX_SOCKETS = !is_windows,
    };

    const curl_config = b.addConfigHeader(.{
        .include_path = "curl_config.h",
        // curl 8.18 ships lib/curl_config-cmake.h.in (8.15 used curl_config.h.cmake)
        .style = .{ .cmake = dep.path("lib/curl_config-cmake.h.in") },
    }, .{
        .CURL_EXTERN_SYMBOL = "__attribute__ ((__visibility__ (\"default\"))",
    });
    curl_config.addValues(config);

    const lib = b.addLibrary(.{ .name = "curl", .root_module = mod });
    lib.root_module.addConfigHeader(curl_config);
    lib.installHeadersDirectory(dep.path("include/curl"), "curl", .{});
    lib.root_module.addCSourceFiles(.{
        .root = dep.path("lib"),
        .flags = &.{
            "-D_GNU_SOURCE",
            "-DHAVE_CONFIG_H",
            "-DCURL_STATICLIB",
            "-DBUILDING_LIBCURL",
        },
        .files = &.{
            // You can include all files from lib, libcurl uses #ifdef-guards to exclude code for disabled functions
            "altsvc.c",              "amigaos.c",              "asyn-ares.c",
            "asyn-base.c",           "asyn-thrdd.c",           "bufq.c",
            "bufref.c",              "cf-h1-proxy.c",          "cf-h2-proxy.c",
            "cf-haproxy.c",          "cf-https-connect.c",     "cf-ip-happy.c",
            "cf-socket.c",           "cfilters.c",             "conncache.c",
            "connect.c",             "content_encoding.c",     "cookie.c",
            "cshutdn.c",             "curl_addrinfo.c",        "curl_endian.c",
            "curl_fnmatch.c",        "curl_fopen.c",           "curl_get_line.c",
            "curl_gethostname.c",    "curl_gssapi.c",          "curl_memrchr.c",
            "curl_ntlm_core.c",      "curl_range.c",           "curl_rtmp.c",
            "curl_sasl.c",           "curl_sha512_256.c",      "curl_share.c",
            "curl_sspi.c",           "curl_threads.c",         "curl_trc.c",
            "curlx/base64.c",        "curlx/dynbuf.c",         "curlx/fopen.c",
            "curlx/inet_ntop.c",     "curlx/inet_pton.c",      "curlx/multibyte.c",
            "curlx/nonblock.c",      "curlx/strcopy.c",        "curlx/strerr.c",
            "curlx/strparse.c",      "curlx/timediff.c",       "curlx/timeval.c",
            "curlx/version_win32.c", "curlx/wait.c",           "curlx/warnless.c",
            "curlx/winapi.c",        "cw-out.c",               "cw-pause.c",
            "dict.c",                "dllmain.c",              "doh.c",
            "dynhds.c",              "easy.c",                 "easygetopt.c",
            "easyoptions.c",         "escape.c",               "fake_addrinfo.c",
            "file.c",                "fileinfo.c",             "formdata.c",
            "ftp.c",                 "ftplistparser.c",        "getenv.c",
            "getinfo.c",             "gopher.c",               "hash.c",
            "headers.c",             "hmac.c",                 "hostip.c",
            "hostip4.c",             "hostip6.c",              "hsts.c",
            "http.c",                "http1.c",                "http2.c",
            "http_aws_sigv4.c",      "http_chunks.c",          "http_digest.c",
            "http_negotiate.c",      "http_ntlm.c",            "http_proxy.c",
            "httpsrr.c",             "idn.c",                  "if2ip.c",
            "imap.c",                "ldap.c",                 "llist.c",
            "macos.c",               "md4.c",                  "md5.c",
            "memdebug.c",            "mime.c",                 "mprintf.c",
            "mqtt.c",                "multi.c",                "multi_ev.c",
            "multi_ntfy.c",          "netrc.c",                "noproxy.c",
            "openldap.c",            "parsedate.c",            "pingpong.c",
            "pop3.c",                "progress.c",             "psl.c",
            "rand.c",                "ratelimit.c",            "request.c",
            "rtsp.c",                "select.c",               "sendf.c",
            "setopt.c",              "sha256.c",               "slist.c",
            "smb.c",                 "smtp.c",                 "socketpair.c",
            "socks.c",               "socks_gssapi.c",         "socks_sspi.c",
            "splay.c",               "strcase.c",              "strdup.c",
            "strequal.c",            "strerror.c",             "system_win32.c",
            "telnet.c",              "tftp.c",                 "transfer.c",
            "uint-bset.c",           "uint-hash.c",            "uint-spbset.c",
            "uint-table.c",          "url.c",                  "urlapi.c",
            "vauth/cleartext.c",     "vauth/cram.c",           "vauth/digest.c",
            "vauth/digest_sspi.c",   "vauth/gsasl.c",          "vauth/krb5_gssapi.c",
            "vauth/krb5_sspi.c",     "vauth/ntlm.c",           "vauth/ntlm_sspi.c",
            "vauth/oauth2.c",        "vauth/spnego_gssapi.c",  "vauth/spnego_sspi.c",
            "vauth/vauth.c",         "version.c",              "vquic/curl_ngtcp2.c",
            "vquic/curl_osslq.c",    "vquic/curl_quiche.c",    "vquic/vquic-tls.c",
            "vquic/vquic.c",         "vssh/libssh.c",          "vssh/libssh2.c",
            "vssh/vssh.c",           "vtls/apple.c",           "vtls/cipher_suite.c",
            "vtls/gtls.c",           "vtls/hostcheck.c",       "vtls/keylog.c",
            "vtls/mbedtls.c",        "vtls/openssl.c",         "vtls/rustls.c",
            "vtls/schannel.c",       "vtls/schannel_verify.c", "vtls/vtls.c",
            "vtls/vtls_scache.c",    "vtls/vtls_spack.c",      "vtls/wolfssl.c",
            "vtls/x509asn1.c",       "ws.c",
        },
    });

    return lib;
}

/// Resolves the semantic version of the build.
///
/// The base version is read from `build.zig.zon`. This can be overridden
/// using the `-Dversion` command-line flag:
/// - If the flag contains a full semantic version (e.g., `1.2.3`), it replaces
///   the base version entirely.
/// - If the flag contains a simple string (e.g., `nightly`), it replaces only
///   the pre-release tag of the base version (e.g., `1.0.0-dev` -> `1.0.0-nightly`).
///
/// For versions that have a pre-release tag and no explicit build metadata,
/// this function automatically enriches the version with the git commit count
/// and short hash (e.g., `1.0.0-dev.5243+dbe45229`).
fn resolveVersion(b: *std.Build) std.SemanticVersion {
    const opt_version = b.option([]const u8, "version", "Override the version of this build");

    const version = if (opt_version) |v|
        std.SemanticVersion.parse(v) catch blk: {
            var fallback = koko_version;
            fallback.pre = v;
            break :blk fallback;
        }
    else
        koko_version;

    // Only enrich versions that have a pre-release field and no explicit build metadata.
    if (version.pre == null or version.build != null) return version;

    // For dev/nightly versions, calculate the commit count and hash
    const git_hash_raw = runGit(b, &.{ "rev-parse", "--short", "HEAD" }) catch return version;
    const commit_hash = std.mem.trim(u8, git_hash_raw, " \n\r");

    const git_count_raw = runGit(b, &.{ "rev-list", "--count", "HEAD" }) catch return version;
    const commit_count = std.mem.trim(u8, git_count_raw, " \n\r");

    return .{
        .major = version.major,
        .minor = version.minor,
        .patch = version.patch,
        .pre = b.fmt("{s}.{s}", .{ version.pre.?, commit_count }),
        .build = commit_hash,
    };
}

/// Build usrsctp as a static library and link it into the koko module.
/// Also exposes the BoringSSL ssl+crypto libs to koko for DTLS.
fn linkWebRtc(b: *Build, mod: *Build.Module, deps_optimize: std.lang.Optimize, deps_step: *Build.Step, is_tsan: bool) !void {
    const target = mod.resolved_target.?;
    const optimize = deps_optimize;

    // ── usrsctp ──────────────────────────────────────────────────────────────
    const usrsctp_dep = b.dependency("usrsctp", .{});

    const usrsctp_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .sanitize_thread = is_tsan,
    });
    usrsctp_mod.addIncludePath(usrsctp_dep.path("usrsctplib"));

    const usrsctp = b.addLibrary(.{ .name = "usrsctp", .root_module = usrsctp_mod });
    usrsctp.installHeadersDirectory(usrsctp_dep.path("usrsctplib"), "usrsctp", .{});

    usrsctp.root_module.addCSourceFiles(.{
        .root = usrsctp_dep.path("usrsctplib"),
        .flags = &.{
            "-D__Userspace__",
            "-DSCTP_PROCESS_LEVEL_LOCKS",
            "-DSCTP_SIMPLE_ALLOCATOR",
            "-DUSE_SCTP_SHA1",
            "-w", // usrsctp has many warnings, suppress them
        },
        .files = &.{
            "netinet/sctp_asconf.c",
            "netinet/sctp_auth.c",
            "netinet/sctp_bsd_addr.c",
            "netinet/sctp_callout.c",
            "netinet/sctp_cc_functions.c",
            "netinet/sctp_crc32.c",
            "netinet/sctp_indata.c",
            "netinet/sctp_input.c",
            "netinet/sctp_output.c",
            "netinet/sctp_pcb.c",
            "netinet/sctp_peeloff.c",
            "netinet/sctp_sha1.c",
            "netinet/sctp_ss_functions.c",
            "netinet/sctp_sysctl.c",
            "netinet/sctp_timer.c",
            "netinet/sctp_userspace.c",
            "netinet/sctp_usrreq.c",
            "netinet/sctputil.c",
            "netinet6/sctp6_usrreq.c",
            "user_environment.c",
            "user_mbuf.c",
            "user_recv_thread.c",
            "user_socket.c",
        },
    });

    mod.linkLibrary(usrsctp);
    deps_step.dependOn(&usrsctp.step);
    mod.addIncludePath(usrsctp_dep.path("usrsctplib"));

    // ── BoringSSL (ssl + crypto) for DTLS ────────────────────────────────────
    // Already built via buildBoringSsl() for curl — reuse the same artifacts.
    const boringssl = buildBoringSsl(b, target, optimize);
    for (boringssl) |lib| {
        mod.linkLibrary(lib);
        deps_step.dependOn(&lib.step);
    }
}

fn linkStbImageWrite(b: *Build, mod: *Build.Module) void {
    // Add the C implementation file for stb_image_write
    mod.addCSourceFile(.{
        .file = b.path("vendor/stb_image_write_impl.c"),
        .flags = &.{},
    });

    // Add include path for the header
    mod.addIncludePath(b.path("vendor"));
}

fn addCImportModules(b: *Build, mod: *Build.Module, target: Build.ResolvedTarget, optimize: std.lang.Optimize) !void {
    const zlib = b.dependency("zlib", .{});
    const curl = b.dependency("curl", .{});
    const idna = b.dependency("libidn2", .{});
    const nghttp2 = b.dependency("nghttp2", .{});
    const usrsctp = b.dependency("usrsctp", .{});
    const sqlite = b.dependency("sqlite3", .{}).builder.dependency("sqlite3", .{});
    const boringssl = b.dependency("boringssl-zig", .{}).builder.dependency("ssl", .{});

    const c_zlib = addTranslateCImport(b, mod, "c_zlib", b.path("src/c/zlib.h"), target, optimize);
    c_zlib.addIncludePath(zlib.path(""));

    const c_curl = addTranslateCImport(b, mod, "c_curl", b.path("src/c/curl.h"), target, optimize);
    if (hasCurlImpersonate(b, target.result.os.tag)) {
        const include = if (target.result.os.tag == .macos or
            !fileExists(b, curl_impersonate_linux_include ++ "/curl/curl.h"))
            curl_impersonate_macos_include
        else
            curl_impersonate_linux_include;
        c_curl.addIncludePath(b.path(include));
    }
    c_curl.addIncludePath(curl.path("include"));
    c_curl.addIncludePath(curl.path("lib"));

    const c_idna = addTranslateCImport(b, mod, "c_idna", b.path("src/c/idna.h"), target, optimize);
    c_idna.addIncludePath(b.path("vendor/libidn2"));
    c_idna.addIncludePath(idna.path("lib"));
    c_idna.addIncludePath(idna.path("unistring"));
    // libidn2's lookup.c sees macOS's weak strchrnul declaration, so the
    // shim inside the static archive is not extracted by the linker. Compile
    // the definition into the consuming module to keep that call non-null.
    if (target.result.os.tag == .macos) {
        mod.addCSourceFile(.{
            .file = b.path("vendor/libidn2/darwin/strchrnul.c"),
            .flags = &.{},
        });
    }

    const c_net = addTranslateCImport(b, mod, "c_net", b.path("src/c/net.h"), target, optimize);
    _ = c_net;
    const c_netdb = addTranslateCImport(b, mod, "c_netdb", b.path("src/c/netdb.h"), target, optimize);
    _ = c_netdb;

    const c_openssl = addTranslateCImport(b, mod, "c_openssl", b.path("src/c/openssl.h"), target, optimize);
    c_openssl.addIncludePath(b.path("vendor"));
    c_openssl.addIncludePath(boringssl.path("include"));

    const c_usrsctp = addTranslateCImport(b, mod, "c_usrsctp", b.path("src/c/usrsctp.h"), target, optimize);
    c_usrsctp.addIncludePath(usrsctp.path("usrsctplib"));
    c_usrsctp.addCFlags(&.{ "-D__Userspace__", "-DSCTP_PROCESS_LEVEL_LOCKS", "-DSCTP_SIMPLE_ALLOCATOR", "-DUSE_SCTP_SHA1" });

    const c_nghttp2 = addTranslateCImport(b, mod, "c_nghttp2", b.path("src/c/nghttp2.h"), target, optimize);
    c_nghttp2.addIncludePath(nghttp2.path("lib/includes"));
    const nghttp2_config = b.addConfigHeader(.{
        .include_path = "nghttp2ver.h",
        .style = .{ .cmake = nghttp2.path("lib/includes/nghttp2/nghttp2ver.h.in") },
    }, .{
        .PACKAGE_VERSION = "1.68.90",
        .PACKAGE_VERSION_NUM = 0x016890,
    });
    c_nghttp2.addConfigHeader(nghttp2_config);

    const c_sqlite = addTranslateCImport(b, mod, "c_sqlite", b.path("src/c/sqlite.h"), target, optimize);
    c_sqlite.addIncludePath(sqlite.path(""));

    const c_stb = addTranslateCImport(b, mod, "c_stb", b.path("vendor/stb_image_write.h"), target, optimize);
    c_stb.addIncludePath(b.path("vendor"));
}

fn addTranslateCImport(
    b: *Build,
    mod: *Build.Module,
    name: []const u8,
    source: Build.LazyPath,
    target: Build.ResolvedTarget,
    optimize: std.lang.Optimize,
) *Build.Step.TranslateC {
    const translate_c = b.addTranslateC(.{
        .root_source_file = source,
        .target = target,
        .optimize = optimize,
    });
    mod.addImport(name, translate_c.createModule());
    return translate_c;
}

/// Helper function to run git commands and return stdout
fn runGit(b: *std.Build, args: []const []const u8) ![]const u8 {
    var code: u8 = undefined;
    const dir = rootPath(b, ".");
    var command: std.ArrayList([]const u8) = .empty;
    defer command.deinit(b.allocator);
    try command.appendSlice(b.allocator, &.{ "git", "-C", dir });
    try command.appendSlice(b.allocator, args);
    return b.runAllowFail(command.items, &code, .ignore);
}

// Keep external V8 manifest and benchmark profile names stable across the toolchain upgrade.
fn legacyOptimizeName(optimize: std.lang.Optimize) []const u8 {
    return switch (optimize) {
        .debug => "Debug",
        .safe => "ReleaseSafe",
        .fast => "ReleaseFast",
        .small => "ReleaseSmall",
    };
}
