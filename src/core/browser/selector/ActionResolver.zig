//! Geometry for host-side selector actions. Scope is constrained to the
//! documents the SelectorEngine permits the caller to inspect.
const std = @import("std");
const Frame = @import("../Frame.zig");
const SelectorEngine = @import("SelectorEngine.zig");
const InputController = @import("../InputController.zig");
const log = @import("../../../support/log.zig");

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

const RejectionReason = enum {
    invalid_element_rect,
    invalid_host_rect,
    missing_parent,
    missing_host,
    inaccessible_host_document,
    missing_host_layout,
    clipped_by_frame,
    clipped_by_root,
    invalid_projected_rect,
    disabled_element,
};

const RejectionError = error{ ElementNotInteractable, StaleElement, LayoutUnavailable };

fn rejectionError(reason: RejectionReason) RejectionError {
    return switch (reason) {
        .missing_parent, .missing_host, .inaccessible_host_document => error.StaleElement,
        .missing_host_layout => error.LayoutUnavailable,
        else => error.ElementNotInteractable,
    };
}

const Diagnostic = struct {
    rect: ?Rect = null,
    parent_id: ?u32 = null,
    viewport_width: ?u32 = null,
    viewport_height: ?u32 = null,
};

/// Rejection diagnostics only: no additional DOM or layout reads, no change
/// to actionability, browsing-context access or input dispatch.
fn reject(reason: RejectionReason, frame: *const Frame, diagnostic: Diagnostic) RejectionError {
    const rect = diagnostic.rect;
    log.warn(.app, "selector action rejected", .{
        .reason = reason,
        .err = rejectionError(reason),
        .frame_id = frame.frameId(),
        .parent_frame_id = diagnostic.parent_id,
        .left = @as(?f64, if (rect) |r| r.left else null),
        .top = @as(?f64, if (rect) |r| r.top else null),
        .right = @as(?f64, if (rect) |r| r.right else null),
        .bottom = @as(?f64, if (rect) |r| r.bottom else null),
        .viewport_width = diagnostic.viewport_width,
        .viewport_height = diagnostic.viewport_height,
    });
    return rejectionError(reason);
}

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
    if (!local.valid()) return reject(.invalid_element_rect, resolved.frame, .{ .rect = local });
    var projected = local;
    var visible = local;
    var child = resolved.frame;
    while (child != root) {
        const parent = child.parent orelse return reject(.missing_parent, child, .{});
        const host = child.iframe orelse return reject(.missing_host, child, .{ .parent_id = parent.frameId() });
        if (!host.asNode().isConnected() or host.getContentDocument(root) != child.document)
            return reject(.inaccessible_host_document, child, .{ .parent_id = parent.frameId() });
        const host_rect = host.asElement().getBoundingClientRect(parent);
        if (host_rect.getWidth() <= 0 or host_rect.getHeight() <= 0) return reject(.invalid_host_rect, child, .{
            .parent_id = parent.frameId(),
            .rect = .{
                .left = host_rect.getLeft(),
                .top = host_rect.getTop(),
                .right = host_rect.getRight(),
                .bottom = host_rect.getBottom(),
            },
        });
        const viewport = parent.iframeInputViewport(host.asElement()) orelse
            return reject(.missing_host_layout, child, .{ .parent_id = parent.frameId() });
        projected = projected.translated(viewport.left, viewport.top);
        visible = visible.clipped(viewport.width, viewport.height);
        if (!visible.valid()) return reject(.clipped_by_frame, child, .{
            .parent_id = parent.frameId(),
            .rect = visible,
            .viewport_width = viewport.width,
            .viewport_height = viewport.height,
        });
        visible = visible.translated(viewport.left, viewport.top);
        child = parent;
    }
    const profile = root.windowProfile();
    visible = visible.clipped(profile.inner_width, profile.inner_height);
    if (!visible.valid()) return reject(.clipped_by_root, root, .{
        .rect = visible,
        .viewport_width = profile.inner_width,
        .viewport_height = profile.inner_height,
    });
    if (!projected.valid()) return reject(.invalid_projected_rect, root, .{ .rect = projected });
    return .{ .frame_id = resolved.frame.frameId(), .local = local, .root = projected, .visible = visible };
}

/// Dispatch an ordinary native pointer action only when the root hit-test
/// confirms the selected element (or its descendant). No alternative target
/// search, force-click, script injection or synthetic state change.
pub fn click(root: *Frame, handle: SelectorEngine.ElementHandle, opts: SelectorEngine.QueryOptions) !void {
    const resolved = try SelectorEngine.resolveHandle(root, handle, opts);
    if (resolved.element.getAttributeSafe(comptime .wrap("disabled")) != null)
        return reject(.disabled_element, resolved.frame, .{});
    const geometry = try geometryFor(root, resolved);
    const x = geometry.visible.left + (geometry.visible.right - geometry.visible.left) / 2;
    const y = geometry.visible.top + (geometry.visible.bottom - geometry.visible.top) / 2;
    // Re-resolve after the layout read, before passing a borrowed DOM target
    // into the synchronous input path.
    const current = try SelectorEngine.resolveHandle(root, handle, opts);
    try InputController.dispatchVerifiedPointerClick(root, x, y, current.frame, current.element);
}

test "ActionResolver: diagnostic reasons preserve existing action errors" {
    try std.testing.expectEqual(error.ElementNotInteractable, rejectionError(.invalid_element_rect));
    try std.testing.expectEqual(error.ElementNotInteractable, rejectionError(.clipped_by_frame));
    try std.testing.expectEqual(error.ElementNotInteractable, rejectionError(.clipped_by_root));
    try std.testing.expectEqual(error.ElementNotInteractable, rejectionError(.disabled_element));
    try std.testing.expectEqual(error.StaleElement, rejectionError(.inaccessible_host_document));
    try std.testing.expectEqual(error.LayoutUnavailable, rejectionError(.missing_host_layout));
}

test "ActionResolver: geometry translation and clipping" {
    const rect = Rect{ .left = -5, .top = 10, .right = 40, .bottom = 60 };
    const clipped = rect.clipped(30, 50).translated(100, 200);
    try std.testing.expectEqual(Rect{ .left = 100, .top = 210, .right = 130, .bottom = 250 }, clipped);
}

const testing = @import("../../../testing/testing.zig");

fn evalFixture(frame: *Frame, source: []const u8) !void {
    var scope: @import("../../js/js.zig").Local.Scope = undefined;
    frame.js.localScope(&scope);
    defer scope.deinit();
    try scope.local.eval(source, "action-resolver-regression");
}

test "ActionResolver: ordinary nested iframe button and native checkbox" {
    defer testing.reset();
    const frame = try testing.test_session.createPage();
    defer testing.test_session.removePage();
    try frame.navigate("about:blank", .{});
    var runner = try frame._session.runner(.{});
    try runner.wait(.{ .ms = 1000 });

    try evalFixture(frame,
        \\document.body.style.cssText = "margin:0;padding:0";
        \\const host = document.createElement("iframe");
        \\host.id = "action-outer";
        \\host.style.cssText = "display:block;box-sizing:content-box;width:400px;height:240px;border:4px solid black;padding:3px;margin:20px";
        \\host.srcdoc = "<!doctype html><body style='margin:0;padding:0'></body>";
        \\document.body.appendChild(host);
    );
    try runner.waitForScript("!!document.getElementById('action-outer').contentDocument?.body", 2000);
    try evalFixture(frame,
        \\const doc = document.getElementById('action-outer').contentDocument;
        \\const nested = doc.createElement("iframe");
        \\nested.id = "action-inner";
        \\nested.style.cssText = "display:block;box-sizing:content-box;width:240px;height:150px;border:3px solid black;padding:2px;margin:10px";
        \\nested.srcdoc = "<!doctype html><style>body{margin:0;padding:0}button,input{display:block;width:80px;height:32px;margin:12px}</style><button id='action-button' class='fixture-button' type='button'>Local button</button><input id='action-check' class='fixture-check' type='checkbox'>";
        \\doc.body.appendChild(nested);
    );
    const button = try runner.waitForSelectorDeep(".fixture-button", 2000);
    const checkbox = try runner.waitForSelectorDeep(".fixture-check", 2000);
    const opts = SelectorEngine.QueryOptions{ .scope = .same_origin_frames };
    const target = try SelectorEngine.resolveHandle(frame, button, opts);
    try evalFixture(target.frame,
        \\const btn = document.getElementById("action-button");
        \\const box = document.getElementById("action-check");
        \\for (const type of ["pointerdown","mousedown","pointerup","mouseup","click"]) {
        \\  btn.addEventListener(type, e => {
        \\    btn.setAttribute("data-events", (btn.getAttribute("data-events") || "") + type + ",");
        \\  });
        \\}
        \\box.addEventListener("change", () => {
        \\  box.setAttribute("data-change", String(box.checked));
        \\});
    );
    const geometry = try getBoundingRect(frame, button, opts);
    try std.testing.expect(geometry.visible.valid());
    try std.testing.expect(geometry.root.left > geometry.local.left);
    try std.testing.expect(geometry.root.top > geometry.local.top);

    // Ordinary local fixture: the child click schedules a message; the
    // parent changes its DOM in a later task, not in the input dispatch.
    try evalFixture(frame,
        \\window.addEventListener('message', e => {
        \\  if (e.origin !== location.origin || e.data !== 'local-action-complete') return;
        \\  document.body.setAttribute('data-action-result', 'received');
        \\});
    );
    try evalFixture(target.frame,
        \\document.getElementById('action-button').addEventListener('click', () => {
        \\  setTimeout(() => window.top.postMessage('local-action-complete', location.origin), 10);
        \\});
    );
    try click(frame, button, opts);
    try runner.settleAfterAction(500);
    // Read the actual live DOM through the existing selector API; do not
    // inject a success marker or evaluate a polling predicate.
    try std.testing.expect((try SelectorEngine.querySelector(frame, "body[data-action-result=received]", .{}, std.testing.allocator)) != null);
    try runner.waitForScript(
        \\document.getElementById('action-outer').contentDocument
        \\  .getElementById('action-inner').contentDocument
        \\  .getElementById('action-button').getAttribute('data-events') === "pointerdown,mousedown,pointerup,mouseup,click,"
    , 2000);
    try click(frame, checkbox, opts);
    try runner.waitForScript(
        \\(() => {
        \\ const box = document.getElementById('action-outer').contentDocument
        \\  .getElementById('action-inner').contentDocument.getElementById('action-check');
        \\ return box.checked === true && box.getAttribute('data-change') === 'true';
        \\})()
    , 2000);

    const live = try SelectorEngine.resolveHandle(frame, button, opts);
    try evalFixture(live.frame, "document.getElementById('action-button').style.display = 'none'");
    try std.testing.expectError(error.ElementNotInteractable, click(frame, button, opts));
    try evalFixture(live.frame, "document.getElementById('action-button').remove()");
    try std.testing.expectError(error.StaleElement, click(frame, button, opts));
    try std.testing.expectError(error.Timeout, runner.waitForSelectorDeep(".never-present", 10));
}
