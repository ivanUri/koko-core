//! Native WebIDL compiler facade used by core tooling and embedders.

pub const compiler = @import("koko_idl").compiler;
pub const ast = @import("koko_idl").ast;
pub const diagnostic = @import("koko_idl").diagnostic;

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

const std = @import("std");
