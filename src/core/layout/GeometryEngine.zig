//! Shared native geometry values for DOM inspection. A source tag is
//! provenance, not a guarantee of CSS conformance or input actionability.
const std = @import("std");
const DOMRect = @import("../webapi/modules/dom/DOMRect.zig");
const Layout = @import("LayoutEngine.zig");

pub const Source = enum {
    layout_snapshot,
    legacy_fallback,
    hidden,
    no_box,
};

pub const Sample = struct {
    rect: DOMRect,
    source: Source,
};

pub fn empty(source: Source) Sample {
    return .{ .rect = .{ ._x = 0, ._y = 0, ._width = 0, ._height = 0 }, .source = source };
}

/// Translate one document-space border box to its own viewport. CSS
/// transforms remain the responsibility of the existing Element layer.
pub fn documentToClientRect(box: Layout.Geometry, scroll_x: f64, scroll_y: f64) DOMRect {
    return .{
        ._x = @as(f64, box.x) - scroll_x,
        ._y = @as(f64, box.y) - scroll_y,
        ._width = @as(f64, box.width),
        ._height = @as(f64, box.height),
    };
}

test "GeometryEngine: document to client coordinates" {
    var box = std.mem.zeroes(Layout.Geometry);
    box.x = 60;
    box.y = 120;
    box.width = 80;
    box.height = 40;
    const rect = documentToClientRect(box, 15, 30);
    try std.testing.expectEqual(@as(f64, 45), rect.getLeft());
    try std.testing.expectEqual(@as(f64, 90), rect.getTop());
    try std.testing.expectEqual(@as(f64, 80), rect.getWidth());
    try std.testing.expectEqual(@as(f64, 40), rect.getHeight());
}

test "GeometryEngine: missing geometry is distinct from a layout snapshot" {
    const sample = empty(.no_box);
    try std.testing.expectEqual(Source.no_box, sample.source);
    try std.testing.expectEqual(@as(f64, 0), sample.rect.getWidth());
}
