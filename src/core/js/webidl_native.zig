//! Native WebIDL compiler facade used by core tooling and embedders.

pub const compiler = @import("koko_idl").compiler;
pub const ast = @import("koko_idl").ast;
pub const diagnostic = @import("koko_idl").diagnostic;
pub const codegen = @import("koko_idl").codegen;
pub const binding_codegen = @import("koko_idl").binding_codegen;
pub const adapter = @import("WebIDLAdapter.zig");
pub const generated = @import("koko_idl_generated");
pub const generated_smoke = generated;

test "native WebIDL facade compiles a minimal interface" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();

    var report = diagnostic.Report.init(arena.allocator());
    const inputs = [_]compiler.Input{
        .{ .path = "core.idl", .source = "interface Core {};" },
    };
    const result = try compiler.compile(arena.allocator(), &inputs, &report);
    try std.testing.expectEqual(@as(usize, 1), result.document.interfaces.len);
    try std.testing.expectEqualStrings("Core", result.symbols[0].name);
}

test "native WebIDL facade compiles cross-file inheritance" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();

    var report = diagnostic.Report.init(arena.allocator());
    const inputs = [_]compiler.Input{
        .{ .path = "child.idl", .source = "interface Child : Base { Base getBase(); };" },
        .{ .path = "base.idl", .source = "interface Base {};" },
    };
    const result = try compiler.compile(arena.allocator(), &inputs, &report);

    try std.testing.expectEqual(@as(usize, 2), result.symbols.len);
    try std.testing.expectEqualStrings("Base", result.symbols[0].name);
    try std.testing.expectEqualStrings("Child", result.symbols[1].name);
    try std.testing.expectEqual(@as(usize, 2), result.document.interfaces.len);
}

const std = @import("std");
