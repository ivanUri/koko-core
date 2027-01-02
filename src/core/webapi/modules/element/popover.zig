//! The Popover API.
//! https://html.spec.whatwg.org/multipage/popover.html
//!
//! Open popovers are kept in `frame._popovers`, bottom of the stack first.
//! Visibility comes from the user-agent rule on `:popover-open`.

const std = @import("std");
const dom_stamp = @import("../../../browser/dom_stamp.zig");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const Element = @import("../dom/Element.zig");
const Node = @import("../dom/Node.zig");
const Event = @import("../event/Event.zig");
const ToggleEvent = @import("../event/ToggleEvent.zig");
const HtmlElement = @import("Html.zig");
const String = @import("../../../../support/string.zig").String;
const log = @import("../../../../support/log.zig");

const Allocator = std.mem.Allocator;

const Kind = enum { auto, manual, hint };

/// The popover state of the element, or null when it has no `popover` attribute.
pub fn kindOf(element: *Element) ?Kind {
    const value = element.getAttributeSafe(comptime .wrap("popover")) orelse return null;
    if (value.len == 0 or std.ascii.eqlIgnoreCase(value, "auto")) return .auto;
    if (std.ascii.eqlIgnoreCase(value, "hint")) return .hint;
    return .manual;
}

pub fn isOpen(element: *Element, frame: *Frame) bool {
    return std.mem.indexOfScalar(*Element, frame._popovers.items, element) != null;
}

fn connected(element: *Element) bool {
    const node = element.asNode();
    return node.isConnected() or node.isInShadowTree();
}

fn restyle(element: *Element, frame: *Frame) void {
    frame.domChangedForNode(element.asNode());
    frame.cssMotionTouch(element, .{ .mutated = true });
}

/// Forget an open popover without events: it left the document or lost its
/// `popover` attribute.
pub fn drop(element: *Element, frame: *Frame) void {
    const index = std.mem.indexOfScalar(*Element, frame._popovers.items, element) orelse return;
    _ = frame._popovers.orderedRemove(index);
    dom_stamp.bump();
    restyle(element, frame);
}

/// Forget every open popover inside a subtree that is being removed.
pub fn removedSubtree(root: *Node, frame: *Frame) void {
    var index = frame._popovers.items.len;
    while (index > 0) {
        index -= 1;
        if (index >= frame._popovers.items.len) continue;
        const element = frame._popovers.items[index];
        if (root.contains(element.asNode())) drop(element, frame);
    }
}

const ToggleStates = struct { old: []const u8, new: []const u8 };

fn dispatchBeforeToggle(element: *Element, states: ToggleStates, cancelable: bool, source: ?*HtmlElement, frame: *Frame) !bool {
    const event = try ToggleEvent.initTrusted(comptime .wrap("beforetoggle"), .{
        .oldState = states.old,
        .newState = states.new,
        .source = source,
        .cancelable = cancelable,
    }, frame);
    const base = event.asEvent();
    base.acquireRef();
    defer _ = base.releaseRef(frame._page);
    try frame._event_manager.dispatch(element.asEventTarget(), base);
    return !base._prevent_default;
}

/// A queued `toggle` event. Repeated changes before it runs are coalesced.
const ToggleTask = struct {
    frame: *Frame,
    arena: Allocator,
    element: *Element,
    states: ToggleStates,

    fn run(ctx: *anyopaque) !?u32 {
        const self: *ToggleTask = @ptrCast(@alignCast(ctx));
        const frame = self.frame;
        const element = self.element;
        const states = self.states;
        _ = frame._popover_toggles.remove(element);
        defer frame.releaseArena(self.arena);

        var scope: js.Local.Scope = undefined;
        frame.js.localScope(&scope);
        defer scope.deinit();

        const event = try ToggleEvent.initTrusted(comptime .wrap("toggle"), .{
            .oldState = states.old,
            .newState = states.new,
        }, frame);
        try frame._event_manager.dispatch(element.asEventTarget(), event.asEvent());
        return null;
    }

    fn finalize(ctx: *anyopaque) void {
        const self: *ToggleTask = @ptrCast(@alignCast(ctx));
        _ = self.frame._popover_toggles.remove(self.element);
        self.frame.releaseArena(self.arena);
    }
};

pub fn queueToggle(element: *Element, states: ToggleStates, frame: *Frame) !void {
    if (frame._popover_toggles.get(element)) |pending| {
        const task: *ToggleTask = @ptrCast(@alignCast(pending));
        task.states.new = states.new;
        return;
    }
    const arena = try frame.getArena(.tiny, "popover.toggle");
    errdefer frame.releaseArena(arena);
    const task = try arena.create(ToggleTask);
    task.* = .{ .frame = frame, .arena = arena, .element = element, .states = states };
    try frame._popover_toggles.put(frame.arena, element, task);
    errdefer _ = frame._popover_toggles.remove(element);
    try frame.js.scheduler.add(task, ToggleTask.run, 0, .{ .name = "popover.toggle", .finalizer = ToggleTask.finalize });
}

fn validate(element: *Element) !void {
    if (kindOf(element) == null) return error.NotSupported;
    if (!connected(element)) return error.InvalidStateError;
}

pub fn show(element: *Element, source: ?*HtmlElement, frame: *Frame) !void {
    try validate(element);
    if (isOpen(element, frame)) return;

    const states = ToggleStates{ .old = "closed", .new = "open" };
    if (!try dispatchBeforeToggle(element, states, true, source, frame)) return;
    // The handler may have changed the element or shown it already.
    try validate(element);
    if (isOpen(element, frame)) return;

    if (kindOf(element).? != .manual) {
        const invoker: ?*Node = if (source) |s| s.asNode() else null;
        try hideUnrelated(element, invoker, frame);
        try validate(element);
    }
    try frame._popovers.append(frame.arena, element);
    dom_stamp.bump();
    restyle(element, frame);
    try queueToggle(element, states, frame);
}

/// Showing an auto popover closes the others, except its own ancestors and the
/// popovers that contain the button that invoked it.
fn hideUnrelated(element: *Element, invoker: ?*Node, frame: *Frame) !void {
    var index = frame._popovers.items.len;
    while (index > 0) {
        index -= 1;
        if (index >= frame._popovers.items.len) continue;
        const open = frame._popovers.items[index];
        const kind = kindOf(open) orelse continue;
        if (kind == .manual) continue;
        if (open.asNode().contains(element.asNode())) continue;
        if (invoker) |node| {
            if (open.asNode().contains(node)) continue;
        }
        try hide(open, frame);
    }
}

pub fn hide(element: *Element, frame: *Frame) !void {
    try validate(element);
    if (!isOpen(element, frame)) return;

    // Nested auto popovers close first.
    if (kindOf(element).? != .manual) {
        var index = frame._popovers.items.len;
        while (index > 0) {
            index -= 1;
            if (index >= frame._popovers.items.len) continue;
            const open = frame._popovers.items[index];
            if (open == element) continue;
            const kind = kindOf(open) orelse continue;
            if (kind != .manual and element.asNode().contains(open.asNode())) try hide(open, frame);
        }
    }

    const states = ToggleStates{ .old = "open", .new = "closed" };
    _ = try dispatchBeforeToggle(element, states, false, null, frame);
    const index = std.mem.indexOfScalar(*Element, frame._popovers.items, element) orelse return;
    _ = frame._popovers.orderedRemove(index);
    dom_stamp.bump();
    restyle(element, frame);
    try queueToggle(element, states, frame);
}

/// Returns whether the popover is open afterwards.
pub fn toggle(element: *Element, force: ?bool, source: ?*HtmlElement, frame: *Frame) !bool {
    try validate(element);
    if (isOpen(element, frame) and force != true) {
        try hide(element, frame);
    } else if (!isOpen(element, frame) and force != false) {
        try show(element, source, frame);
    }
    return isOpen(element, frame);
}

/// Activation behaviour of a button with `popovertarget`.
pub fn activate(invoker: *Element, frame: *Frame) !void {
    const AttrAssociatedElement = @import("../dom/AttrAssociatedElement.zig");
    const target = try AttrAssociatedElement.getSingle(invoker, .popover_target, frame) orelse return;
    if (kindOf(target) == null or !connected(target)) return;
    const source = invoker.is(HtmlElement);
    const action = invoker.getAttributeSafe(String.wrap("popovertargetaction")) orelse "toggle";
    const open = isOpen(target, frame);
    if (std.ascii.eqlIgnoreCase(action, "show")) {
        if (!open) try show(target, source, frame);
    } else if (std.ascii.eqlIgnoreCase(action, "hide")) {
        if (open) try hide(target, frame);
    } else if (open) {
        try hide(target, frame);
    } else {
        try show(target, source, frame);
    }
}

/// Escape closes the topmost auto popover.
pub fn closeTopmost(frame: *Frame) void {
    var index = frame._popovers.items.len;
    while (index > 0) {
        index -= 1;
        const element = frame._popovers.items[index];
        const kind = kindOf(element) orelse continue;
        if (kind == .manual) continue;
        hide(element, frame) catch |err| log.debug(.frame, "popover.escape", .{ .err = err });
        return;
    }
}

const testing = @import("../../../../testing/testing.zig");
test "WebApi: popover" {
    try testing.htmlRunner("element/popover.html", .{});
}
