// Fullscreen and Pointer Lock. Koko has no display to take over and no cursor
// to lock, so both features report themselves unsupported in the way their
// specifications define: nothing ever enters the state, requests reject and the
// matching error event is fired.
// https://fullscreen.spec.whatwg.org/
// https://w3c.github.io/pointerlock/

const std = @import("std");
const js = @import("../../../js/js.zig");

const Frame = @import("../../../browser/Frame.zig");
const String = @import("../../../../support/string.zig").String;
const Element = @import("Element.zig");
const Document = @import("Document.zig");
const Event = @import("../event/Event.zig");
const EventTarget = @import("../event/EventTarget.zig");

const Allocator = std.mem.Allocator;

pub fn requestFullscreen(element: *Element, frame: *Frame) !js.Promise {
    const owner = element.asNode().ownerFrame(frame);
    // A disconnected element reports the failure on its document.
    const target = if (element.asNode().isConnected())
        element.asNode().asEventTarget()
    else
        owner.document.asNode().asEventTarget();
    try queueError(owner, target, .fullscreen);
    return frame.js.local.?.rejectPromise(.{ .type_error = "Fullscreen is not supported" });
}

pub fn exitFullscreen(_: *Document, frame: *Frame) js.Promise {
    return frame.js.local.?.rejectPromise(.{ .type_error = "Document is not in fullscreen mode" });
}

pub fn requestPointerLock(element: *Element, frame: *Frame) !js.Promise {
    const owner = element.asNode().ownerFrame(frame);
    try queueError(owner, owner.document.asNode().asEventTarget(), .pointer_lock);
    return frame.js.local.?.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } });
}

const Kind = enum { fullscreen, pointer_lock };

/// One pending error event. Exactly one of `run` or `finalize` releases it.
const Task = struct {
    frame: *Frame,
    arena: Allocator,
    target: *EventTarget,
    kind: Kind,

    fn finalize(ctx: *anyopaque) void {
        const self: *Task = @ptrCast(@alignCast(ctx));
        self.frame.releaseArena(self.arena);
    }

    fn run(ctx: *anyopaque) !?u32 {
        const self: *Task = @ptrCast(@alignCast(ctx));
        const frame = self.frame;
        defer frame.releaseArena(self.arena);
        if (frame.isGoingAway()) return null;

        var scope: js.Local.Scope = undefined;
        frame.js.localScope(&scope);
        defer scope.deinit();

        const typ: String = switch (self.kind) {
            .fullscreen => .wrap("fullscreenerror"),
            .pointer_lock => .wrap("pointerlockerror"),
        };
        const event = try Event.initTrusted(typ, .{
            .bubbles = true,
            .composed = self.kind == .fullscreen,
        }, frame._page);
        try frame._event_manager.dispatch(self.target, event);
        return null;
    }
};

fn queueError(frame: *Frame, target: *EventTarget, kind: Kind) !void {
    const arena = try frame.getArena(.tiny, "fullscreen.Task");
    errdefer frame.releaseArena(arena);
    const task = try arena.create(Task);
    task.* = .{ .frame = frame, .arena = arena, .target = target, .kind = kind };
    try frame.js.scheduler.add(task, Task.run, 0, .{
        .name = "fullscreen.error",
        .finalizer = Task.finalize,
    });
}
