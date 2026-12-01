//! Geometry for host-side selector actions. Scope is constrained to the
//! documents the SelectorEngine permits the caller to inspect.
const std = @import("std");
const Frame = @import("../Frame.zig");
const SelectorEngine = @import("SelectorEngine.zig");
const InputController = @import("../InputController.zig");

pub const Rect = struct {
    left: f64,
    top: f64,
    right: f64,
    bottom: f64,

    fn valid(self: Rect) bool {
        return std.math.isFinite(self.left) and std.math.isFinite(self.top) and
            std.math.isFinite(self.right) and std.math.isFinite(self.bottom) and
            self.right > self.left and self.bottom > self.top;
    }

    fn translated(self: Rect, x: f64, y: f64) Rect {
        return .{ .left = self.left + x, .top = self.top + y, .right = self.right + x, .bottom = self.bottom + y };
    }

    fn clipped(self: Rect, width: u32, height: u32) Rect {
        return .{
            .left = @max(self.left, 0),
            .top = @max(self.top, 0),
            .right = @min(self.right, @as(f64, @floatFromInt(width))),
            .bottom = @min(self.bottom, @as(f64, @floatFromInt(height))),
        };
    }
};

pub const Geometry = struct {
    frame_id: u32,
    local: Rect,
    root: Rect,
    /// Intersection with ancestor frame content viewports and root viewport.
    visible: Rect,
};

/// Compute geometry on demand, without modifying DOM or dispatching events.
/// This is a layout snapshot, not a promise of future actionability.
pub fn getBoundingRect(root: *Frame, handle: SelectorEngine.ElementHandle, opts: SelectorEngine.QueryOptions) !Geometry {
    const resolved = try SelectorEngine.resolveHandle(root, handle, opts);
    return geometryFor(root, resolved);
}

fn geometryFor(root: *Frame, resolved: SelectorEngine.ResolvedElement) !Geometry {
    const rect = resolved.element.getBoundingClientRect(resolved.frame);
    const local = Rect{
        .left = rect.getLeft(),
        .top = rect.getTop(),
        .right = rect.getRight(),
        .bottom = rect.getBottom(),
    };
    if (!local.valid()) return error.ElementNotInteractable;
    var projected = local;
    var visible = local;
    var child = resolved.frame;
    while (child != root) {
        const parent = child.parent orelse return error.StaleElement;
        const host = child.iframe orelse return error.StaleElement;
        if (!host.asNode().isConnected() or host.getContentDocument(root) != child.document)
            return error.StaleElement;
        const host_rect = host.asElement().getBoundingClientRect(parent);
        if (host_rect.getWidth() <= 0 or host_rect.getHeight() <= 0) return error.ElementNotInteractable;
        const viewport = parent.iframeInputViewport(host.asElement()) orelse return error.LayoutUnavailable;
        projected = projected.translated(viewport.left, viewport.top);
        visible = visible.clipped(viewport.width, viewport.height);
        if (!visible.valid()) return error.ElementNotInteractable;
        visible = visible.translated(viewport.left, viewport.top);
        child = parent;
    }
    const profile = root.windowProfile();
    visible = visible.clipped(profile.inner_width, profile.inner_height);
    if (!visible.valid() or !projected.valid()) return error.ElementNotInteractable;
    return .{ .frame_id = resolved.frame.frameId(), .local = local, .root = projected, .visible = visible };
}

/// Dispatch an ordinary native pointer action only when the root hit-test
/// confirms the selected element (or its descendant). No alternative target
/// search, force-click, script injection or synthetic state change.
pub fn click(root: *Frame, handle: SelectorEngine.ElementHandle, opts: SelectorEngine.QueryOptions) !void {
    const resolved = try SelectorEngine.resolveHandle(root, handle, opts);
    if (resolved.element.getAttributeSafe(comptime .wrap("disabled")) != null)
        return error.ElementNotInteractable;
    const geometry = try geometryFor(root, resolved);
    const x = geometry.visible.left + (geometry.visible.right - geometry.visible.left) / 2;
    const y = geometry.visible.top + (geometry.visible.bottom - geometry.visible.top) / 2;
    // Re-resolve after the layout read, before passing a borrowed DOM target
    // into the synchronous input path.
    const current = try SelectorEngine.resolveHandle(root, handle, opts);
    try InputController.dispatchVerifiedPointerClick(root, x, y, current.frame, current.element);
}

test "ActionResolver: geometry translation and clipping" {
    const rect = Rect{ .left = -5, .top = 10, .right = 40, .bottom = 60 };
    const clipped = rect.clipped(30, 50).translated(100, 200);
    try std.testing.expectEqual(Rect{ .left = 100, .top = 210, .right = 130, .bottom = 250 }, clipped);
}
