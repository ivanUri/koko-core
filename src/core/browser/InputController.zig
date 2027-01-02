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

const Element = @import("../webapi/modules/dom/Element.zig");
const Frame = @import("Frame.zig");
const Node = @import("../webapi/modules/dom/Node.zig");
const interactive = @import("interactive.zig");
const log = @import("../../support/log.zig");
const MouseEvent = @import("../webapi/modules/event/MouseEvent.zig");
const PointerEvent = @import("../webapi/modules/event/PointerEvent.zig");
const pointer_capture = @import("../webapi/modules/event/pointer_capture.zig");
const String = @import("../../support/string.zig").String;
const HumanInput = @import("HumanInput.zig");
const WheelEvent = @import("../webapi/modules/event/WheelEvent.zig");

const IS_DEBUG = builtin.optimize == .debug;

const primary_button_mask: u16 = 1;
const default_ready_timeout_ms: u32 = 15_000;
const cdp_ready_timeout_ms: u32 = 2_000;
const nearest_activation_max_dist: f64 = 200.0;

/// Browser-style pointer activation at viewport coordinates in `root_frame`.
pub fn dispatchPointerClick(root_frame: *Frame, x: f64, y: f64) !void {
    const hit = (try waitForActivationHit(root_frame, x, y, default_ready_timeout_ms)) orelse return;
    try dispatchActivationOnTarget(hit);
}

/// Strict coordinate action for resolved DOM targets. Do not run the legacy
/// activation search or reposition a click to a neighbouring element.
pub fn dispatchVerifiedPointerClick(root_frame: *Frame, x: f64, y: f64, expected_frame: *Frame, expected_element: *Element) !void {
    const hit = (try root_frame.hitTestForInput(x, y)) orelse return error.ElementObscured;
    if (hit.frame != expected_frame or
        (hit.element != expected_element and !expected_element.asNode().contains(hit.element.asNode())))
        return error.ElementObscured;
    root_frame._last_pointer_x = x;
    root_frame._last_pointer_y = y;
    hit.frame._last_pointer_x = hit.client_x;
    hit.frame._last_pointer_y = hit.client_y;
    try dispatchPointerOver(hit);
    try dispatchPointerDown(hit);
    try dispatchPointerUpAndClick(hit);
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
    // Drop the creator reference held by the script constructor path.
    defer wheel.asEvent().releaseRef(hit.frame._page);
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
    // A protocol client names a point and verifies what received it, as for a
    // real pointer: never move the point or retarget it.
    if (fast) return raw;
    return try refineInputHit(raw, false);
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
    hit.frame._pointer_capture.buttons_down = true;

    try dispatchPointerEvent(hit, comptime .wrap("pointerdown"), down_opts, 0.5);
    try dispatchMouseEvent(hit, comptime .wrap("mousedown"), down_opts);
}

fn dispatchPointerUpAndClick(hit: Frame.InputHit) !void {
    const base = baseEventOpts(hit);
    var up_opts = base;
    up_opts.buttons = 0;

    try dispatchPointerEvent(hit, comptime .wrap("pointerup"), up_opts, 0.0);
    try dispatchMouseEvent(hit, comptime .wrap("mouseup"), up_opts);

    // A captured click goes to the capture target, although capture itself is
    // released before the click fires.
    const click_hit = captured(hit);
    try pointer_capture.end(hit.frame);

    var click_opts = base;
    click_opts.detail = 1;
    try dispatchMouseEvent(click_hit, comptime .wrap("click"), click_opts);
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

/// Retarget input to the element holding pointer capture, if any.
fn captured(hit: Frame.InputHit) Frame.InputHit {
    var result = hit;
    if (hit.frame._pointer_capture.active) |element| result.element = element;
    return result;
}

fn dispatchMouseEvent(hit: Frame.InputHit, typ: String, opts: MouseEvent.Options) !void {
    // `click` picks its target before capture is released.
    const is_click = std.mem.eql(u8, typ.str(), "click");
    const target = if (is_click) hit else captured(hit);
    const mouse_event = try MouseEvent.initTrusted(typ, opts, target.frame);
    try target.frame._event_manager.dispatch(target.element.asEventTarget(), mouse_event.asEvent());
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
    try pointer_capture.process(hit.frame);
    const target = captured(hit);
    const pointer_event = try PointerEvent.initTrusted(typ, opts, target.frame);
    try target.frame._event_manager.dispatch(target.element.asEventTarget(), pointer_event.asEvent());
}

const testing = @import("../../testing/testing.zig");
const Document = @import("../webapi/modules/dom/Document.zig");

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

// Exercise real DOM insertion, not the fragment parser's internal path. Keep
// V8 scopes short: pumping a runner while a Local.Scope is installed can block
// callbacks belonging to a nested realm.
fn localIframeEval(frame: *Frame, source: []const u8) !void {
    var scope: @import("../js/js.zig").Local.Scope = undefined;
    frame.js.localScope(&scope);
    defer scope.deinit();
    try scope.local.eval(source, "native-iframe-regression");
}

fn localIframeCreate(frame: *Frame, source: []const u8, id: []const u8, target_id: ?[]const u8) !struct { host: *Element, child: *Frame } {
    try localIframeEval(frame, source);
    var runner = try testing.test_session.runner(.{});
    var timer = try Timer.start();
    while (true) {
        if (frame.document.getElementById(id, frame)) |host| {
            if (host.asNode().is(@import("../webapi/modules/element/html/IFrame.zig"))) |iframe| {
                if (iframe._window) |window| {
                    const child = window._frame;
                    const target_ready = if (target_id) |target|
                        child.document.getElementById(target, child) != null
                    else
                        child.document.is(Document.HTMLDocument).?.getBody() != null;
                    if (child.realmReadyForExternalObservers() and target_ready and child.realmParseComplete()) {
                        std.debug.print("[iframe-test] ready host={s} parent={d} child={d} url={s}\n", .{
                            id, frame.frameId(), child.frameId(), child.url,
                        });
                        return .{ .host = host, .child = child };
                    }
                }
            }
        }
        if (timer.read() / std.time.ns_per_ms >= 3000) {
            std.debug.print("[iframe-test] fixture timeout host={s} target={?s}\n", .{ id, target_id });
            return error.LocalIframeNotReady;
        }
        _ = try runner.tick(.{ .ms = 20 });
    }
}

fn localIframeRequire(condition: bool, stage: []const u8) !void {
    if (!condition) {
        std.debug.print("[iframe-test] FAIL stage={s}\n", .{stage});
        return error.LocalIframeAssertionFailed;
    }
    std.debug.print("[iframe-test] PASS stage={s}\n", .{stage});
}

fn localIframeProject(parent: *Frame, host: *Element, x: f64, y: f64) !struct { x: f64, y: f64 } {
    const rect = host.getBoundingClientRect(parent);
    const geometry = parent.layoutGeometry(host.asNode()) orelse return error.MissingHostGeometry;
    const px = rect.getLeft() + @as(f64, geometry.border_left) + @as(f64, geometry.padding_left) + x;
    const py = rect.getTop() + @as(f64, geometry.border_top) + @as(f64, geometry.padding_top) + y;
    std.debug.print("[iframe-test] project frame={d} rect=({d},{d},{d},{d}) border=({d},{d}) local=({d},{d}) parent=({d},{d})\n", .{
        parent.frameId(),     rect.getLeft(),      rect.getTop(), rect.getWidth(), rect.getHeight(),
        geometry.border_left, geometry.border_top, x,             y,               px,
        py,
    });
    try localIframeRequire(px >= rect.getLeft() and px < rect.getRight() and
        py >= rect.getTop() and py < rect.getBottom(), "projected point inside host");
    return .{ .x = px, .y = py };
}

fn localIframeCheckHit(frame: *Frame, x: f64, y: f64, target: *Element, stage: []const u8) !void {
    const hit = try frame.document.elementFromPoint(x, y, frame);
    std.debug.print("[iframe-test] {s} frame={d} point=({d},{d}) expected={s} actual={s}\n", .{
        stage,                                         frame.frameId(), x, y, @tagName(target.getTag()),
        if (hit) |h| @tagName(h.getTag()) else "null",
    });
    try localIframeRequire(hit != null and hit.? == target, stage);
}

test "InputController: local iframe coordinate routing and native click" {
    const frame = try testing.test_session.createPage();
    defer testing.test_session.removePage();
    try frame.navigate("about:blank", .{});
    var runner = try testing.test_session.runner(.{});
    try runner.wait(.{ .ms = 1000 });
    const fixture = try localIframeCreate(frame,
        \\const host = document.createElement("iframe");
        \\host.id = "host";
        \\host.style.cssText = "display:block;box-sizing:content-box;width:300px;height:180px;border:4px solid black;padding:0;margin:20px";
        \\host.addEventListener("click", () => host.setAttribute("data-parent-clicked","yes"));
        \\host.srcdoc = "<!doctype html><style>html,body{margin:0;padding:0}button{display:block;width:100px;height:40px;margin:16px}</style><button type='button' id='target'>Local button</button>";
        \\document.body.appendChild(host);
    , "host", "target");
    const host = fixture.host;
    const child = fixture.child;
    const target = child.document.getElementById("target", child) orelse return error.MissingChildTarget;
    try localIframeEval(child,
        \\const target = document.getElementById("target");
        \\for (const [event, attr] of [["pointerdown","data-down"],["mousedown","data-mousedown"],["pointerup","data-up"],["mouseup","data-mouseup"],["click","data-clicked"]]) {
        \\    target.addEventListener(event, () => target.setAttribute(attr, "yes"));
        \\}
    );
    const host_rect = host.getBoundingClientRect(frame);
    const target_rect = target.getBoundingClientRect(child);
    const viewport = child.windowProfile();
    std.debug.print("\n[iframe-test] parent={d} child={d} viewport={d}x{d} target=({d},{d},{d},{d})\n", .{
        frame.frameId(),       child.frameId(),      viewport.inner_width,   viewport.inner_height,
        target_rect.getLeft(), target_rect.getTop(), target_rect.getWidth(), target_rect.getHeight(),
    });
    try localIframeRequire(viewport.inner_width == 300 and viewport.inner_height == 180, "child content viewport");
    try localIframeRequire(target_rect.getWidth() > 0 and target_rect.getHeight() > 0, "child target has layout");
    const cx = target_rect.getLeft() + target_rect.getWidth() / 2;
    const cy = target_rect.getTop() + target_rect.getHeight() / 2;
    const point = try localIframeProject(frame, host, cx, cy);

    try localIframeCheckHit(frame, point.x, point.y, host, "parent hit");
    try localIframeCheckHit(child, cx, cy, target, "child hit");
    const routed = (try frame.hitTestForInput(point.x, point.y)) orelse return error.NoRoutedHit;
    std.debug.print("[iframe-test] routed-frame={d} tag={s} point=({d},{d})\n", .{
        routed.frame.frameId(), @tagName(routed.element.getTag()), routed.client_x, routed.client_y,
    });
    try localIframeRequire(routed.frame == child and routed.element == target, "routed child target");
    try localIframeRequire(@abs(cx - routed.client_x) <= 0.01 and @abs(cy - routed.client_y) <= 0.01, "routed child coordinates");
    try localIframeRequire((try frame.inputHitInChild(host, host_rect.getLeft(), host_rect.getTop())) == null, "border does not enter child");
    try localIframeRequire((try frame.inputHitInChild(host, host_rect.getRight() + 1, point.y)) == null, "outside does not enter child");
    try localIframeRequire(target.getAttributeSafe(.wrap("data-clicked")) == null, "no click before input");

    std.debug.print("[iframe-test] dispatch native pointer click\n", .{});
    try dispatchPointerClick(frame, point.x, point.y);
    inline for (.{ "data-down", "data-mousedown", "data-up", "data-mouseup", "data-clicked" }) |attr| {
        const observed = target.getAttributeSafe(.wrap(attr));
        try localIframeRequire(observed != null and std.mem.eql(u8, observed.?, "yes"), attr);
    }
    try localIframeRequire(host.getAttributeSafe(.wrap("data-parent-clicked")) == null, "no parent click");
}

test "InputController: local iframe nested coordinate routing" {
    const frame = try testing.test_session.createPage();
    defer testing.test_session.removePage();
    try frame.navigate("about:blank", .{});
    var runner = try testing.test_session.runner(.{});
    try runner.wait(.{ .ms = 1000 });
    const outer = try localIframeCreate(frame,
        \\const outer = document.createElement("iframe");
        \\outer.id = "outer";
        \\outer.style.cssText = "display:block;box-sizing:content-box;width:400px;height:240px;border:3px solid black;padding:0";
        \\outer.srcdoc = "<!doctype html><body></body>";
        \\document.body.appendChild(outer);
    , "outer", null);
    const inner = try localIframeCreate(outer.child,
        \\const inner = document.createElement("iframe");
        \\inner.id = "inner";
        \\inner.style.cssText = "display:block;box-sizing:content-box;width:200px;height:120px;border:2px solid black;padding:0";
        \\inner.srcdoc = "<!doctype html><button type='button' id='target' style='display:block;width:80px;height:32px'>Local button</button>";
        \\document.body.appendChild(inner);
    , "inner", "target");
    const leaf = inner.child;
    const target = leaf.document.getElementById("target", leaf) orelse return error.MissingChildTarget;
    try localIframeEval(leaf,
        \\const target = document.getElementById("target");
        \\target.addEventListener("click", () => target.setAttribute("data-clicked", "yes"));
    );
    const target_rect = target.getBoundingClientRect(leaf);
    try localIframeRequire(target_rect.getWidth() > 0 and target_rect.getHeight() > 0, "nested target has layout");
    const cx = target_rect.getLeft() + target_rect.getWidth() / 2;
    const cy = target_rect.getTop() + target_rect.getHeight() / 2;
    const middle_point = try localIframeProject(outer.child, inner.host, cx, cy);
    const point = try localIframeProject(frame, outer.host, middle_point.x, middle_point.y);
    try localIframeCheckHit(frame, point.x, point.y, outer.host, "nested outer hit");
    try localIframeCheckHit(outer.child, middle_point.x, middle_point.y, inner.host, "nested inner hit");
    try localIframeCheckHit(leaf, cx, cy, target, "nested leaf hit");
    const hit = (try frame.hitTestForInput(point.x, point.y)) orelse return error.NoRoutedHit;
    std.debug.print("\n[iframe-test] nested parent={d} middle={d} leaf={d} routed={d} point=({d},{d})\n", .{
        frame.frameId(), outer.child.frameId(), leaf.frameId(), hit.frame.frameId(), hit.client_x, hit.client_y,
    });
    try localIframeRequire(hit.frame == leaf and hit.element == target, "nested routed target");
    try localIframeRequire(@abs(cx - hit.client_x) <= 0.01 and @abs(cy - hit.client_y) <= 0.01, "nested routed coordinates");
    try localIframeRequire(target.getAttributeSafe(.wrap("data-clicked")) == null, "nested no click before input");
    try dispatchPointerClick(frame, point.x, point.y);
    const clicked = target.getAttributeSafe(.wrap("data-clicked"));
    try localIframeRequire(clicked != null and std.mem.eql(u8, clicked.?, "yes"), "nested native click");
}
