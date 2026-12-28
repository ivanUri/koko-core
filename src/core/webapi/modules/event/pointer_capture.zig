// https://w3c.github.io/pointerevents/#pointer-capture
//
// Koko has one active pointer, the mouse (pointerId 1). Capture is tracked per
// Frame: a captured element does not receive input that lands in another frame.

const Frame = @import("../../../browser/Frame.zig");
const Element = @import("../dom/Element.zig");
const String = @import("../../../../support/string.zig").String;
const PointerEvent = @import("PointerEvent.zig");

pub const mouse_pointer_id = 1;

pub const State = struct {
    /// Set by script; becomes `active` before the next pointer event.
    pending: ?*Element = null,
    active: ?*Element = null,
    /// Whether a button of the mouse pointer is down. Capture needs one.
    buttons_down: bool = false,

    pub fn set(self: *State, element: *Element, pointer_id: i32) !void {
        if (pointer_id != mouse_pointer_id) return error.NotFound;
        if (!element.asNode().isConnected()) return error.InvalidStateError;
        if (self.buttons_down) self.pending = element;
    }

    pub fn release(self: *State, element: *Element, pointer_id: i32) !void {
        if (pointer_id != mouse_pointer_id) return error.NotFound;
        if (self.pending == element) self.pending = null;
    }

    pub fn has(self: *const State, element: *const Element, pointer_id: i32) bool {
        const pending = self.pending orelse return false;
        return pointer_id == mouse_pointer_id and pending == element;
    }
};

/// Apply a pending capture change, firing lostpointercapture and
/// gotpointercapture.
pub fn process(frame: *Frame) !void {
    const state = &frame._pointer_capture;
    if (state.pending) |element| {
        if (!element.asNode().isConnected()) state.pending = null;
    }
    if (state.active == state.pending) return;

    const old = state.active;
    const new = state.pending;
    // Commit first: a listener may request another change.
    state.active = new;

    if (old) |element| {
        const target = if (element.asNode().isConnected()) element.asNode() else frame.document.asNode();
        try fire(frame, target.asEventTarget(), .wrap("lostpointercapture"));
    }
    if (new) |element| {
        try fire(frame, element.asNode().asEventTarget(), .wrap("gotpointercapture"));
    }
}

/// End of the pointer's press: capture is released implicitly.
pub fn end(frame: *Frame) !void {
    frame._pointer_capture.buttons_down = false;
    frame._pointer_capture.pending = null;
    try process(frame);
}

fn fire(frame: *Frame, target: *@import("EventTarget.zig"), typ: String) !void {
    const event = try PointerEvent.initTrusted(typ, .{
        .bubbles = true,
        .cancelable = false,
        .composed = true,
        .pointerId = mouse_pointer_id,
        .pointerType = "mouse",
        .isPrimary = true,
    }, frame);
    try frame._event_manager.dispatch(target, event.asEvent());
}
