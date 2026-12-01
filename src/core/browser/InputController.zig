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
const Timer = @import("../../support/timer.zig");
const builtin = @import("builtin");

const Element = @import("../dom/Element.zig");
const Frame = @import("Frame.zig");
const Node = @import("../dom/Node.zig");
const interactive = @import("interactive.zig");
const log = @import("../../support/log.zig");
const MouseEvent = @import("../webapi/event/MouseEvent.zig");
const PointerEvent = @import("../webapi/event/PointerEvent.zig");
const String = @import("../../support/string.zig").String;
const HumanInput = @import("HumanInput.zig");
const WheelEvent = @import("../webapi/event/WheelEvent.zig");

const IS_DEBUG = builtin.mode == .Debug;

const primary_button_mask: u16 = 1;
const default_ready_timeout_ms: u32 = 15_000;
const cdp_ready_timeout_ms: u32 = 2_000;
const nearest_activation_max_dist: f64 = 200.0;

/// Browser-style pointer activation at viewport coordinates in `root_frame`.
pub fn dispatchPointerClick(root_frame: *Frame, x: f64, y: f64) !void {
    const hit = (try waitForActivationHit(root_frame, x, y, default_ready_timeout_ms)) orelse return;
    try dispatchActivationOnTarget(hit);
}

/// Activate a known element (MCP/CDP node click) without re-hit-testing.
pub fn dispatchActivationOnElement(element: *Element, frame: *Frame) !void {
    const hit = makeHitForElement(element, frame);
    try dispatchActivationOnTarget(hit);
}

/// Fast activation for Koko.clickNode / automation.
///
/// Uses a **trusted** `click` (not `HTMLElement.click()`, which is untrusted).
/// Fluent/React on signup.live.com ignore untrusted clicks on primary Next.
///
/// Intentionally not the full pointerdown/up chain: that path can deadlock the
/// CDP transport when nested in evaluate/submit. Trusted click still runs
/// default actions via EventManager (`handleClick` → form submit).
///
/// **Must not** call `makeHitForElement` / `getActivationBoundingClientRect`.
/// Fluent SPA trees make hit-test origin walks pathologically expensive
/// (`computeLayoutOriginForHitTestDepth` + sibling visibility), blocking the
/// CDP thread for tens of seconds so `Runtime.evaluate` times out after
/// `Koko.clickNode` returns. Click default actions only need the target element;
/// clientX/Y are immaterial for form submit / React handlers.
pub fn dispatchActivationOnElementFast(element: *Element, frame: *Frame) !void {
    const hit = Frame.InputHit{
        .element = element,
        .frame = frame,
        .client_x = 0,
        .client_y = 0,
    };
    if (shouldFocusOnActivation(hit.element, hit.frame)) {
        hit.element.focus(hit.frame) catch {};
    }
    var click_opts = baseEventOpts(hit);
    click_opts.detail = 1;
    try dispatchMouseEvent(hit, comptime .wrap("click"), click_opts);
}

/// Press half of a primary-button activation (CDP `mousePressed`).
pub fn dispatchPointerDownAt(root_frame: *Frame, x: f64, y: f64) !void {
    try dispatchPointerDownAtOpts(root_frame, x, y, default_ready_timeout_ms);
}

/// CDP path — caller already waited for widgets; avoid blocking the transport.
pub fn dispatchPointerDownAtCdp(root_frame: *Frame, x: f64, y: f64) !void {
    try dispatchPointerDownAtOpts(root_frame, x, y, cdp_ready_timeout_ms);
}

/// Release half of a primary-button activation (CDP `mouseReleased`).
pub fn dispatchPointerUpAt(root_frame: *Frame, x: f64, y: f64) !void {
    try dispatchPointerUpAtOpts(root_frame, x, y, default_ready_timeout_ms);
}

/// CDP path — paired with `dispatchPointerDownAtCdp`.
pub fn dispatchPointerUpAtCdp(root_frame: *Frame, x: f64, y: f64) !void {
    try dispatchPointerUpAtOpts(root_frame, x, y, cdp_ready_timeout_ms);
}

fn dispatchPointerDownAtOpts(root_frame: *Frame, x: f64, y: f64, timeout_ms: u32) !void {
    const cdp_fast = timeout_ms <= cdp_ready_timeout_ms;
    if (cdp_fast) {
        root_frame._last_pointer_x = x;
        root_frame._last_pointer_y = y;
    } else {
        try HumanInput.movePointerTo(root_frame, x, y, .{ .steps = 8, .step_delay_ms = 4 });
    }
    const hit = (try waitForActivationHit(root_frame, x, y, timeout_ms)) orelse return;
    const effective = resolveEffectiveHit(hit);
    root_frame._input_press_hit = effective;
    try dispatchPointerOver(effective);
    try dispatchPointerDown(effective);
}

fn dispatchPointerUpAtOpts(root_frame: *Frame, x: f64, y: f64, timeout_ms: u32) !void {
    const hit = root_frame._input_press_hit orelse blk: {
        const raw = (try waitForActivationHit(root_frame, x, y, timeout_ms)) orelse return;
        break :blk resolveEffectiveHit(raw);
    };
    root_frame._input_press_hit = null;
    try dispatchPointerUpAndClick(hit);
}

pub fn makeHitForElement(element: *Element, frame: *Frame) Frame.InputHit {
    return centerHitOnElement(.{
        .element = element,
        .frame = frame,
        .client_x = 0,
        .client_y = 0,
    });
}

fn dispatchActivationOnTarget(hit: Frame.InputHit) !void {
    const effective = resolveEffectiveHit(hit);
    try HumanInput.movePointerTo(effective.frame, effective.client_x, effective.client_y, .{});
    try dispatchPointerOver(effective);
    try dispatchPointerDown(effective);
    try dispatchPointerUpAndClick(effective);
}

/// Update last pointer position without dispatching events (CDP fast path).
pub fn stashPointerAt(root_frame: *Frame, x: f64, y: f64) void {
    root_frame._last_pointer_x = x;
    root_frame._last_pointer_y = y;
}

/// Pointer/mouse move at viewport coordinates (no button press).
pub fn dispatchPointerMoveAt(root_frame: *Frame, x: f64, y: f64) !void {
    const hit = (try resolveHitOnce(root_frame, x, y, true)) orelse {
        root_frame._last_pointer_x = x;
        root_frame._last_pointer_y = y;
        return;
    };
    const base = baseEventOpts(hit);
    try dispatchPointerEvent(hit, comptime .wrap("pointermove"), base, 0.0);
    try dispatchMouseEvent(hit, comptime .wrap("mousemove"), base);
    root_frame._last_pointer_x = x;
    root_frame._last_pointer_y = y;
}

/// Wheel event at viewport coordinates.
pub fn dispatchWheelAt(root_frame: *Frame, x: f64, y: f64, delta_y: f64) !void {
    const hit = (try resolveHitOnce(root_frame, x, y, true)) orelse return;
    const wheel = try WheelEvent.init("wheel", .{
        .bubbles = true,
        .cancelable = true,
        .composed = true,
        .clientX = x,
        .clientY = y,
        .deltaY = delta_y,
        .deltaMode = WheelEvent.DOM_DELTA_PIXEL,
    }, hit.frame);
    try hit.frame._event_manager.dispatch(hit.element.asEventTarget(), wheel.asEvent());
}

fn resolveEffectiveHit(hit: Frame.InputHit) Frame.InputHit {
    return redirectIframeHit(hit) catch |err| blk: {
        if (comptime IS_DEBUG) {
            log.debug(.frame, "iframe hit redirect failed", .{ .err = err });
        }
        break :blk hit;
    };
}

/// If the hit landed on a parent-frame iframe element, re-target the child
/// browsing context.
fn redirectIframeHit(hit: Frame.InputHit) !Frame.InputHit {
    if (hit.element.getTag() != .iframe) return hit;
    return (try refineIframeHit(hit)) orelse hit;
}

fn waitForActivationHit(root_frame: *Frame, x: f64, y: f64, timeout_ms: u32) !?Frame.InputHit {
    const fast = timeout_ms <= cdp_ready_timeout_ms;
    // CDP split press/release must not block the transport on widget polling.
    if (fast) {
        var raw_hit: ?Frame.InputHit = null;
        if (try resolveHitOnce(root_frame, x, y, true)) |hit| {
            if (isActionableHit(hit, root_frame)) {
                logActivation(hit);
                return hit;
            }
            raw_hit = hit;
        }
        if (raw_hit) |hit| {
            logActivation(hit);
            return hit;
        }
        return null;
    }

    var timer = try Timer.start();
    var runner = try root_frame._session.runner(.{});

    while (true) {
        if (try resolveHitOnce(root_frame, x, y, false)) |hit| {
            if (isActionableHit(hit, root_frame)) {
                logActivation(hit);
                return hit;
            }
        }

        const elapsed: u32 = @intCast(timer.read() / std.time.ns_per_ms);
        if (elapsed >= timeout_ms) {
            if (try resolveHitOnce(root_frame, x, y, false)) |hit| {
                logActivation(hit);
                return hit;
            }
            return null;
        }

        // Runner.tick already blocks on the next network/scheduler wake-up.
        // A second fixed sleep made hit testing depend on an arbitrary 10ms
        // polling quantum and added latency to every activation.
        _ = try runner.tick(.{ .ms = 50 });
    }
}

fn resolveHitOnce(root_frame: *Frame, x: f64, y: f64, fast: bool) !?Frame.InputHit {
    const raw = (try root_frame.hitTestForInput(x, y)) orelse return null;
    // Once the coordinate hit test has entered a child browsing context,
    // keep that exact target and local coordinates. The activation heuristic
    // must not move a coordinate click to a different document or element.
    if (raw.frame != root_frame or raw.element.getTag() == .iframe) return raw;
    return try refineInputHit(raw, fast);
}

fn isActionableHit(hit: Frame.InputHit, root_frame: *Frame) bool {
    // Widget iframe (Turnstile / reCAPTCHA): accept any elementFromPoint hit in
    // the child browsing context, including bare div/span markup without roles.
    if (hit.frame != root_frame) {
        return hit.element.getTag() != .iframe;
    }
    if (isStructuralContainer(hit.element)) return false;
    return isActivationTarget(hit.element, hit.frame);
}

fn logActivation(hit: Frame.InputHit) void {
    log.info(.frame, "input activation", .{
        .frame_url = hit.frame.url,
        .tag = hit.element.getTag(),
        .role = hit.element.getAttributeSafe(comptime .wrap("role")),
        .id = hit.element.getAttributeSafe(comptime .wrap("id")),
        .class = hit.element.getAttributeSafe(comptime .wrap("class")),
        .has_listeners = hasPointerActivationListeners(hit.element, hit.frame),
        .x = hit.client_x,
        .y = hit.client_y,
    });
    if (comptime IS_DEBUG) {
        log.debug(.frame, "input hit resolved", .{
            .url = hit.frame.url,
            .node = hit.element,
            .x = hit.client_x,
            .y = hit.client_y,
        });
    }
}

fn refineInputHit(hit: Frame.InputHit, fast: bool) !Frame.InputHit {
    return refineInputHitDepth(hit, fast, 0);
}

fn refineInputHitDepth(hit: Frame.InputHit, fast: bool, depth: u8) !Frame.InputHit {
    if (hit.element.getTag() == .iframe) {
        if (try refineIframeHit(hit)) |child_hit| return refineInputHitDepth(child_hit, fast, depth);
        return hit;
    }

    if (isActivationTarget(hit.element, hit.frame) and !isStructuralContainer(hit.element)) {
        return centerHitOnElement(hit);
    }

    // elementFromPoint commonly returns a span/svg inside a button. Walking a
    // handful of ancestors is deterministic and cheap, and avoids a full DOM
    // activation scan for ordinary SPA controls.
    if (findActivationAncestor(hit.element, hit.frame)) |ancestor| {
        return centerHitOnElement(.{
            .element = ancestor,
            .frame = hit.frame,
            .client_x = hit.client_x,
            .client_y = hit.client_y,
        });
    }

    if (!fast) {
        if (try findBestActivationTarget(hit.frame, hit.client_x, hit.client_y)) |better| {
            return centerHitOnElement(.{
                .element = better,
                .frame = hit.frame,
                .client_x = hit.client_x,
                .client_y = hit.client_y,
            });
        }
    }

    return hit;
}

fn refineIframeHit(hit: Frame.InputHit) !?Frame.InputHit {
    // Never guess an iframe target using a different layout or search for
    // arbitrary interactive descendants outside the coordinate hit.
    return hit.frame.inputHitInChild(hit.element, hit.client_x, hit.client_y);
}

fn centerHitOnElement(hit: Frame.InputHit) Frame.InputHit {
    const rect = hit.element.getActivationBoundingClientRect(hit.frame);
    if (rect.getWidth() <= 0 and rect.getHeight() <= 0) return hit;
    if (hit.client_x >= rect.getLeft() and hit.client_x <= rect.getRight() and
        hit.client_y >= rect.getTop() and hit.client_y <= rect.getBottom())
    {
        return hit;
    }
    return .{
        .element = hit.element,
        .frame = hit.frame,
        .client_x = rect.getLeft() + @max(rect.getWidth(), 1) / 2,
        .client_y = rect.getTop() + @max(rect.getHeight(), 1) / 2,
    };
}

fn isStructuralContainer(element: *Element) bool {
    return switch (element.getTag()) {
        .html, .body, .iframe => true,
        else => false,
    };
}

fn isActivationTarget(element: *Element, frame: *Frame) bool {
    if (isStructuralContainer(element)) return false;
    return isInteractiveActivationTarget(element, frame);
}

fn findActivationAncestor(element: *Element, frame: *Frame) ?*Element {
    var node = element.asNode()._parent;
    var depth: u8 = 0;
    while (node) |current| : (depth += 1) {
        if (depth >= 16) return null;
        if (current.is(Element)) |ancestor| {
            if (isActivationTarget(ancestor, frame)) return ancestor;
        }
        node = current._parent;
    }
    return null;
}

fn isInteractiveActivationTarget(element: *Element, frame: *Frame) bool {
    const html_el = element.is(Element.Html) orelse return false;

    switch (element.getTag()) {
        .button, .summary, .details, .select, .textarea, .label => return true,
        .anchor, .area => return element.getAttributeSafe(comptime .wrap("href")) != null,
        .input => {
            if (element.is(Element.Html.Input)) |input| {
                return input._input_type != .hidden;
            }
            return false;
        },
        else => {},
    }

    if (element.getAttributeSafe(comptime .wrap("role"))) |role| {
        if (interactive.isInteractiveRole(role)) return true;
    }

    if (element.getAttributeSafe(comptime .wrap("aria-label"))) |label| {
        if (label.len > 0) return true;
    }

    if (hasPointerActivationListeners(element, frame)) return true;

    // iframe tabindex defaults to 0 but activation must pierce into the child frame.
    if (html_el.getTabIndex() >= 0 and element.getTag() != .iframe) return true;

    return false;
}

fn hasPointerActivationListeners(element: *Element, frame: *Frame) bool {
    const html_el = element.is(Element.Html) orelse return false;
    const target = html_el.asEventTarget();
    const target_ptr = @intFromPtr(target);

    inline for (.{
        .onclick,
        .onmousedown,
        .onmouseup,
        .onpointerdown,
        .onpointerup,
    }) |handler| {
        if (frame._event_target_attr_listeners.contains(.{ .target = target, .handler = handler })) {
            return true;
        }
    }

    var it = frame._event_manager.base.lookup.iterator();
    while (it.next()) |entry| {
        if (entry.key_ptr.event_target != target_ptr) continue;
        const type_name = entry.key_ptr.type_string.str();
        if (std.mem.eql(u8, type_name, "click") or
            std.mem.eql(u8, type_name, "mousedown") or
            std.mem.eql(u8, type_name, "mouseup") or
            std.mem.eql(u8, type_name, "pointerdown") or
            std.mem.eql(u8, type_name, "pointerup"))
        {
            return true;
        }
    }
    return false;
}

fn findBestActivationTarget(frame: *Frame, x: f64, y: f64) !?*Element {
    if (findInteractiveElementAt(frame, x, y)) |el| return el;
    if (findListenerElementAt(frame, x, y)) |el| return el;
    if (findNearestInteractiveElement(frame, x, y)) |el| return el;
    if (findNearestListenerElement(frame, x, y)) |el| return el;
    if (findSmallestActivationTarget(frame)) |el| return el;
    return findSmallestListenerTarget(frame);
}

fn walkElements(
    frame: *Frame,
    cb: *const fn (*Element, *Frame, *anyopaque) void,
    ctx: *anyopaque,
    max_nodes: ?usize,
) void {
    const root = frame.document.asNode();
    var stack: std.ArrayList(*Node) = .empty;
    stack.append(frame.call_arena, root) catch return;
    var visited: usize = 0;

    while (stack.items.len > 0) {
        if (max_nodes) |limit| {
            if (visited >= limit) return;
        }
        visited += 1;
        const node = stack.pop() orelse break;
        if (node.is(Element)) |element| {
            cb(element, frame, ctx);

            if (frame._element_shadow_roots.get(element)) |shadow_root| {
                var shadow_child = shadow_root.asNode().lastChild();
                while (shadow_child) |c| {
                    stack.append(frame.call_arena, c) catch {};
                    shadow_child = c.previousSibling();
                }
            }
        }

        var child = node.lastChild();
        while (child) |c| {
            stack.append(frame.call_arena, c) catch {};
            child = c.previousSibling();
        }
    }
}

const CollectInteractiveCtx = struct {
    x: f64,
    y: f64,
    best: ?*Element = null,
    best_area: f64 = std.math.inf(f64),
};

fn collectInteractiveAt(element: *Element, frame: *Frame, ctx_ptr: *anyopaque) void {
    const ctx: *CollectInteractiveCtx = @ptrCast(@alignCast(ctx_ptr));
    if (!element.checkVisibilityCached(null, frame)) return;
    if (!isActivationTarget(element, frame)) return;

    const rect = element.getActivationBoundingClientRect(frame);
    const w = @max(rect.getWidth(), 0);
    const h = @max(rect.getHeight(), 0);
    if (w <= 0 or h <= 0) return;

    if (ctx.x < rect.getLeft() or ctx.x > rect.getRight() or
        ctx.y < rect.getTop() or ctx.y > rect.getBottom())
    {
        return;
    }

    const area = w * h;
    if (area < ctx.best_area) {
        ctx.best = element;
        ctx.best_area = area;
    }
}

fn findInteractiveElementAt(frame: *Frame, x: f64, y: f64) ?*Element {
    var ctx = CollectInteractiveCtx{ .x = x, .y = y };
    walkElements(frame, collectInteractiveAt, &ctx, null);
    return ctx.best;
}

fn collectListenerAt(element: *Element, frame: *Frame, ctx_ptr: *anyopaque) void {
    const ctx: *CollectInteractiveCtx = @ptrCast(@alignCast(ctx_ptr));
    if (!element.checkVisibilityCached(null, frame)) return;
    if (!hasPointerActivationListeners(element, frame)) return;

    const rect = element.getActivationBoundingClientRect(frame);
    const w = @max(rect.getWidth(), 0);
    const h = @max(rect.getHeight(), 0);
    if (w <= 0 or h <= 0) return;

    if (ctx.x < rect.getLeft() or ctx.x > rect.getRight() or
        ctx.y < rect.getTop() or ctx.y > rect.getBottom())
    {
        return;
    }

    const area = w * h;
    if (area < ctx.best_area) {
        ctx.best = element;
        ctx.best_area = area;
    }
}

fn findListenerElementAt(frame: *Frame, x: f64, y: f64) ?*Element {
    var ctx = CollectInteractiveCtx{ .x = x, .y = y };
    walkElements(frame, collectListenerAt, &ctx, null);
    return ctx.best;
}

const NearestInteractiveCtx = struct {
    x: f64,
    y: f64,
    best: ?*Element = null,
    best_dist: f64 = std.math.inf(f64),
};

fn collectNearestInteractive(element: *Element, frame: *Frame, ctx_ptr: *anyopaque) void {
    const ctx: *NearestInteractiveCtx = @ptrCast(@alignCast(ctx_ptr));
    if (!element.checkVisibilityCached(null, frame)) return;
    if (!isActivationTarget(element, frame)) return;

    const rect = element.getActivationBoundingClientRect(frame);
    const w = @max(rect.getWidth(), 1);
    const h = @max(rect.getHeight(), 1);
    const cx = rect.getLeft() + w / 2;
    const cy = rect.getTop() + h / 2;
    const dx = ctx.x - cx;
    const dy = ctx.y - cy;
    const dist = @sqrt(dx * dx + dy * dy);
    if (dist > nearest_activation_max_dist) return;

    if (dist < ctx.best_dist) {
        ctx.best = element;
        ctx.best_dist = dist;
    }
}

fn findNearestInteractiveElement(frame: *Frame, x: f64, y: f64) ?*Element {
    var ctx = NearestInteractiveCtx{ .x = x, .y = y };
    walkElements(frame, collectNearestInteractive, &ctx, null);
    return ctx.best;
}

fn collectNearestListener(element: *Element, frame: *Frame, ctx_ptr: *anyopaque) void {
    const ctx: *NearestInteractiveCtx = @ptrCast(@alignCast(ctx_ptr));
    if (!element.checkVisibilityCached(null, frame)) return;
    if (!hasPointerActivationListeners(element, frame)) return;

    const rect = element.getActivationBoundingClientRect(frame);
    const w = @max(rect.getWidth(), 1);
    const h = @max(rect.getHeight(), 1);
    const cx = rect.getLeft() + w / 2;
    const cy = rect.getTop() + h / 2;
    const dx = ctx.x - cx;
    const dy = ctx.y - cy;
    const dist = @sqrt(dx * dx + dy * dy);
    if (dist > nearest_activation_max_dist) return;

    if (dist < ctx.best_dist) {
        ctx.best = element;
        ctx.best_dist = dist;
    }
}

fn findNearestListenerElement(frame: *Frame, x: f64, y: f64) ?*Element {
    var ctx = NearestInteractiveCtx{ .x = x, .y = y };
    walkElements(frame, collectNearestListener, &ctx, null);
    return ctx.best;
}

const SmallestActivationCtx = struct {
    best: ?*Element = null,
    best_area: f64 = std.math.inf(f64),
};

fn collectSmallestActivation(element: *Element, frame: *Frame, ctx_ptr: *anyopaque) void {
    const ctx: *SmallestActivationCtx = @ptrCast(@alignCast(ctx_ptr));
    if (!element.checkVisibilityCached(null, frame)) return;
    if (!isActivationTarget(element, frame)) return;

    const rect = element.getActivationBoundingClientRect(frame);
    const area = @max(rect.getWidth(), 1) * @max(rect.getHeight(), 1);
    if (area < ctx.best_area) {
        ctx.best = element;
        ctx.best_area = area;
    }
}

fn findSmallestActivationTarget(frame: *Frame) ?*Element {
    var ctx = SmallestActivationCtx{};
    walkElements(frame, collectSmallestActivation, &ctx, null);
    return ctx.best;
}

const SmallestListenerCtx = struct {
    best: ?*Element = null,
    best_area: f64 = std.math.inf(f64),
};

fn collectSmallestListener(element: *Element, frame: *Frame, ctx_ptr: *anyopaque) void {
    const ctx: *SmallestListenerCtx = @ptrCast(@alignCast(ctx_ptr));
    if (!element.checkVisibilityCached(null, frame)) return;
    if (!hasPointerActivationListeners(element, frame)) return;

    const rect = element.getActivationBoundingClientRect(frame);
    const area = @max(rect.getWidth(), 1) * @max(rect.getHeight(), 1);
    if (area < ctx.best_area) {
        ctx.best = element;
        ctx.best_area = area;
    }
}

fn findSmallestListenerTarget(frame: *Frame) ?*Element {
    var ctx = SmallestListenerCtx{};
    walkElements(frame, collectSmallestListener, &ctx, null);
    return ctx.best;
}

fn dispatchPointerOver(hit: Frame.InputHit) !void {
    const base = baseEventOpts(hit);

    try dispatchPointerEvent(hit, comptime .wrap("pointerover"), base, 0.0);
    try dispatchPointerEvent(hit, comptime .wrap("pointerenter"), .{
        .bubbles = false,
        .cancelable = false,
        .composed = false,
        .clientX = base.clientX,
        .clientY = base.clientY,
        .button = base.button,
        .buttons = 0,
    }, 0.0);
    try dispatchMouseEvent(hit, comptime .wrap("mouseover"), base);
    try dispatchMouseEvent(hit, comptime .wrap("mouseenter"), .{
        .bubbles = false,
        .cancelable = false,
        .composed = false,
        .clientX = base.clientX,
        .clientY = base.clientY,
        .button = base.button,
        .buttons = 0,
    });
}

fn dispatchPointerDown(hit: Frame.InputHit) !void {
    if (shouldFocusOnActivation(hit.element, hit.frame)) {
        hit.element.focus(hit.frame) catch {};
    }

    const base = baseEventOpts(hit);
    var down_opts = base;
    down_opts.buttons = primary_button_mask;

    try dispatchPointerEvent(hit, comptime .wrap("pointerdown"), down_opts, 0.5);
    try dispatchMouseEvent(hit, comptime .wrap("mousedown"), down_opts);
}

fn dispatchPointerUpAndClick(hit: Frame.InputHit) !void {
    const base = baseEventOpts(hit);
    var up_opts = base;
    up_opts.buttons = 0;

    try dispatchPointerEvent(hit, comptime .wrap("pointerup"), up_opts, 0.0);
    try dispatchMouseEvent(hit, comptime .wrap("mouseup"), up_opts);

    var click_opts = base;
    click_opts.detail = 1;
    try dispatchMouseEvent(hit, comptime .wrap("click"), click_opts);
}

fn baseEventOpts(hit: Frame.InputHit) MouseEvent.Options {
    return .{
        .bubbles = true,
        .cancelable = true,
        .composed = true,
        .clientX = hit.client_x,
        .clientY = hit.client_y,
        .screenX = hit.client_x,
        .screenY = hit.client_y,
        .button = 0,
        .buttons = 0,
    };
}

fn shouldFocusOnActivation(element: *Element, frame: *Frame) bool {
    if (element.getAttributeSafe(comptime .wrap("disabled")) != null) return false;
    const html_el = element.is(Element.Html) orelse return false;
    if (html_el.getTabIndex() >= 0) return true;
    if (element.getAttributeSafe(comptime .wrap("role"))) |role| {
        if (interactive.isInteractiveRole(role)) return true;
    }
    _ = frame;
    return false;
}

fn dispatchMouseEvent(hit: Frame.InputHit, typ: String, opts: MouseEvent.Options) !void {
    const mouse_event = try MouseEvent.initTrusted(typ, opts, hit.frame);
    try hit.frame._event_manager.dispatch(hit.element.asEventTarget(), mouse_event.asEvent());
}

fn dispatchPointerEvent(
    hit: Frame.InputHit,
    typ: String,
    base: MouseEvent.Options,
    pressure: f64,
) !void {
    const opts = PointerEvent.Options{
        .bubbles = base.bubbles,
        .cancelable = base.cancelable,
        .composed = base.composed,
        .clientX = base.clientX,
        .clientY = base.clientY,
        .screenX = base.screenX,
        .screenY = base.screenY,
        .button = base.button,
        .buttons = base.buttons,
        .pointerId = 1,
        .pointerType = "mouse",
        .isPrimary = true,
        .pressure = pressure,
    };
    const pointer_event = try PointerEvent.initTrusted(typ, opts, hit.frame);
    try hit.frame._event_manager.dispatch(hit.element.asEventTarget(), pointer_event.asEvent());
}

const testing = @import("../../testing/testing.zig");
const Document = @import("../dom/Document.zig");

test "InputController: checkbox activation focuses target" {
    const frame = try testing.test_session.createPage();
    defer testing.test_session.removePage();
    try frame.navigate("about:blank", .{});
    var runner = try testing.test_session.runner(.{});
    try runner.wait(.{ .ms = 1000 });

    const doc = frame.document;
    const html_doc = doc.is(Document.HTMLDocument).?;
    const body = html_doc.getBody().?;
    try frame.parseHtmlAsChildren(body.asNode(),
        \\<div id="cb" role="checkbox" tabindex="0" style="width:28px;height:28px;position:absolute;left:10px;top:10px"></div>
    );

    const cb = doc.getElementById("cb", frame).?;
    try dispatchActivationOnElement(cb, frame);

    try testing.expect(frame.document._active_element != null);
    try testing.expect(frame.document._active_element.? == cb);
}

test "InputController: refines html container to checkbox child" {
    const frame = try testing.test_session.createPage();
    defer testing.test_session.removePage();
    try frame.navigate("about:blank", .{});
    var runner = try testing.test_session.runner(.{});
    try runner.wait(.{ .ms = 1000 });

    const doc = frame.document;
    const html_doc = doc.is(Document.HTMLDocument).?;
    const body = html_doc.getBody().?;
    try frame.parseHtmlAsChildren(body.asNode(),
        \\<div id="cb" role="checkbox" tabindex="0" style="width:28px;height:28px;position:absolute;left:10px;top:10px"></div>
    );

    const html_el = doc.getDocumentElement().?;
    const hit = try refineInputHit(.{
        .element = html_el,
        .frame = frame,
        .client_x = 24,
        .client_y = 24,
    }, false);

    try testing.expectEqualStrings("cb", hit.element.getAttributeSafe(comptime .wrap("id")).?);
    try testing.expect(isActivationTarget(hit.element, frame));
}


test "InputController: local iframe coordinate routing and native click" {
    const frame = try testing.test_session.createPage();
    defer testing.test_session.removePage();
    try frame.navigate("about:blank", .{});
    var runner = try testing.test_session.runner(.{});
    try runner.wait(.{ .ms = 1000 });
    const body = frame.document.is(Document.HTMLDocument).?.getBody().?;
    try frame.parseHtmlAsChildren(body.asNode(),
        \\<iframe id="host" onclick="this.setAttribute('data-parent-clicked','yes')" style="display:block;width:300px;height:180px;border:4px solid black;padding:0;margin:20px" srcdoc="<!doctype html><style>body{margin:0}button{display:block;width:100px;height:40px;margin:16px}</style><button id='target' onpointerdown='this.setAttribute(&quot;data-down&quot;,&quot;yes&quot;)' onmousedown='this.setAttribute(&quot;data-mousedown&quot;,&quot;yes&quot;)' onpointerup='this.setAttribute(&quot;data-up&quot;,&quot;yes&quot;)' onmouseup='this.setAttribute(&quot;data-mouseup&quot;,&quot;yes&quot;)' onclick='this.setAttribute(&quot;data-clicked&quot;,&quot;yes&quot;)'>Local button</button>"></iframe>
    );
    try runner.wait(.{ .ms = 1000 });
    const host = frame.document.getElementById("host", frame) orelse return error.MissingHost;
    const iframe = host.asNode().is(@import("../webapi/element/html/IFrame.zig")) orelse return error.MissingIframe;
    const child_window = iframe._window orelse return error.MissingChildWindow;
    const child = child_window._frame;
    const target = child.document.getElementById("target", child) orelse return error.MissingChildTarget;

    const host_rect = host.getBoundingClientRect(frame);
    const host_geometry = frame.layoutGeometry(host.asNode()) orelse return error.MissingHostGeometry;
    const target_rect = target.getBoundingClientRect(child);
    const viewport = child.windowProfile();
    try testing.expectEqual(@as(u32, 300), viewport.inner_width);
    try testing.expectEqual(@as(u32, 180), viewport.inner_height);
    const cx = target_rect.getLeft() + target_rect.getWidth() / 2;
    const cy = target_rect.getTop() + target_rect.getHeight() / 2;
    const x = host_rect.getLeft() + @as(f64, host_geometry.border_left) + @as(f64, host_geometry.padding_left) + cx;
    const y = host_rect.getTop() + @as(f64, host_geometry.border_top) + @as(f64, host_geometry.padding_top) + cy;
    std.debug.print("\n[iframe-test] parent={d} child={d} viewport={d}x{d} point=({d},{d}) child-point=({d},{d})\n", .{
        frame.frameId(), child.frameId(), viewport.inner_width, viewport.inner_height, x, y, cx, cy,
    });

    const parent_hit = (try frame.document.elementFromPoint(x, y, frame)) orelse return error.NoParentHit;
    std.debug.print("[iframe-test] parent-hit={s}\n", .{@tagName(parent_hit.getTag())});
    try testing.expect(parent_hit == host);
    const child_hit = (try child.document.elementFromPoint(cx, cy, child)) orelse return error.NoChildHit;
    std.debug.print("[iframe-test] child-hit={s}\n", .{@tagName(child_hit.getTag())});
    try testing.expect(child_hit == target);
    const routed = (try frame.hitTestForInput(x, y)) orelse return error.NoRoutedHit;
    std.debug.print("[iframe-test] routed-frame={d} tag={s} point=({d},{d})\n", .{
        routed.frame.frameId(), @tagName(routed.element.getTag()), routed.client_x, routed.client_y,
    });
    try testing.expect(routed.frame == child);
    try testing.expect(routed.element == target);
    try testing.expectApproxEqAbs(cx, routed.client_x, 0.01);
    try testing.expectApproxEqAbs(cy, routed.client_y, 0.01);

    // Border and outside coordinates cannot enter the child context.
    try testing.expect((try frame.inputHitInChild(host, host_rect.getLeft(), host_rect.getTop())) == null);
    try testing.expect((try frame.inputHitInChild(host, host_rect.getRight() + 1, y)) == null);
    try testing.expect(target.getAttributeSafe(comptime .wrap("data-clicked")) == null);
    try dispatchPointerClick(frame, x, y);
    const clicked = target.getAttributeSafe(comptime .wrap("data-clicked")) orelse return error.ChildClickNotDelivered;
    std.debug.print("[iframe-test] child click callback={s}\n", .{clicked});
    try testing.expectEqualStrings("yes", clicked);
    inline for (.{ "data-down", "data-mousedown", "data-up", "data-mouseup" }) |attr| {
        const observed = target.getAttributeSafe(comptime .wrap(attr)) orelse {
            std.debug.print("[iframe-test] missing event marker {s}\n", .{attr});
            return error.ChildPointerEventNotDelivered;
        };
        try testing.expectEqualStrings("yes", observed);
    }
    try testing.expect(host.getAttributeSafe(comptime .wrap("data-parent-clicked")) == null);
}

test "InputController: local iframe nested coordinate routing" {
    const frame = try testing.test_session.createPage();
    defer testing.test_session.removePage();
    try frame.navigate("about:blank", .{});
    var runner = try testing.test_session.runner(.{});
    try runner.wait(.{ .ms = 1000 });
    const body = frame.document.is(Document.HTMLDocument).?.getBody().?;
    try frame.parseHtmlAsChildren(body.asNode(),
        \\<iframe id="outer" style="display:block;width:400px;height:240px;border:3px solid black;padding:0" srcdoc="<!doctype html><body></body>"></iframe>
    );
    try runner.wait(.{ .ms = 1000 });
    const outer = frame.document.getElementById("outer", frame) orelse return error.MissingOuter;
    const outer_iframe = outer.asNode().is(@import("../webapi/element/html/IFrame.zig")) orelse return error.MissingIframe;
    const middle = (outer_iframe._window orelse return error.MissingChildWindow)._frame;
    const middle_body = middle.document.is(Document.HTMLDocument).?.getBody().?;
    try middle.parseHtmlAsChildren(middle_body.asNode(),
        \\<iframe id="inner" style="display:block;width:200px;height:120px;border:2px solid black;padding:0" srcdoc="<!doctype html><button id='target' style='display:block;width:80px;height:32px' onclick='this.setAttribute(&quot;data-clicked&quot;,&quot;yes&quot;)'>Local button</button>"></iframe>
    );
    try runner.wait(.{ .ms = 1000 });
    const inner = middle.document.getElementById("inner", middle) orelse return error.MissingInner;
    const inner_iframe = inner.asNode().is(@import("../webapi/element/html/IFrame.zig")) orelse return error.MissingIframe;
    const leaf = (inner_iframe._window orelse return error.MissingChildWindow)._frame;
    const target = leaf.document.getElementById("target", leaf) orelse return error.MissingChildTarget;
    const outer_rect = outer.getBoundingClientRect(frame);
    const inner_rect = inner.getBoundingClientRect(middle);
    const outer_geometry = frame.layoutGeometry(outer.asNode()) orelse return error.MissingHostGeometry;
    const inner_geometry = middle.layoutGeometry(inner.asNode()) orelse return error.MissingHostGeometry;
    const target_rect = target.getBoundingClientRect(leaf);
    const cx = target_rect.getLeft() + target_rect.getWidth() / 2;
    const cy = target_rect.getTop() + target_rect.getHeight() / 2;
    const x = outer_rect.getLeft() + @as(f64, outer_geometry.border_left) + @as(f64, outer_geometry.padding_left) +
        inner_rect.getLeft() + @as(f64, inner_geometry.border_left) + @as(f64, inner_geometry.padding_left) + cx;
    const y = outer_rect.getTop() + @as(f64, outer_geometry.border_top) + @as(f64, outer_geometry.padding_top) +
        inner_rect.getTop() + @as(f64, inner_geometry.border_top) + @as(f64, inner_geometry.padding_top) + cy;
    const hit = (try frame.hitTestForInput(x, y)) orelse return error.NoRoutedHit;
    std.debug.print("\n[iframe-test] nested parent={d} middle={d} leaf={d} routed={d} point=({d},{d})\n", .{
        frame.frameId(), middle.frameId(), leaf.frameId(), hit.frame.frameId(), hit.client_x, hit.client_y,
    });
    try testing.expect(hit.frame == leaf);
    try testing.expect(hit.element == target);
    try testing.expectApproxEqAbs(cx, hit.client_x, 0.01);
    try testing.expectApproxEqAbs(cy, hit.client_y, 0.01);
    try dispatchPointerClick(frame, x, y);
    try testing.expectEqualStrings("yes", target.getAttributeSafe(comptime .wrap("data-clicked")) orelse return error.ChildClickNotDelivered);
}
