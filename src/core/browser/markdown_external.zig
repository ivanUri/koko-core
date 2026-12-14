//! Adapter for the standalone Markdown engine.
//!
//! DOM-aware exports continue to use markdown.zig.  This adapter is for
//! callers that already have an HTML snapshot and want the hardened native
//! renderer without constructing a temporary core DOM.

const external = @import("koko_markdown");

pub const Options = external.Options;
pub const Renderer = external.Renderer;
pub const Stream = external.Stream;

pub fn convert(allocator: @import("std").mem.Allocator, html: []const u8, options: Options) ![]u8 {
    return external.convert(allocator, html, options);
}

pub fn convertToWriter(
    allocator: @import("std").mem.Allocator,
    html: []const u8,
    writer: *@import("std").Io.Writer,
    options: Options,
) !void {
    return external.convertToWriter(allocator, html, writer, options);
}

test "core markdown adapter delegates to standalone renderer" {
    const result = try convert(std.testing.allocator, "<h1>Koko</h1><p>Core</p>", .{});
    defer std.testing.allocator.free(result);
    try std.testing.expectEqualStrings("# Koko\n\nCore", result);
}

const std = @import("std");
