//! Animation: playback state, timing and events.
//! https://drafts.csswg.org/web-animations-1/#animations
//!
//! Animations follow the real timeline, keyframes can be committed to inline
//! style, but running effects are not sampled into computed style.

const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const Element = @import("../dom/Element.zig");
const Node = @import("../dom/Node.zig");
const Event = @import("../event/Event.zig");
const EventTarget = @import("../event/EventTarget.zig");
const AnimationPlaybackEvent = @import("../event/data/AnimationPlaybackEvent.zig");
const effects = @import("effect.zig");
const timelines = @import("timeline.zig");

const log = @import("../../../../support/log.zig");
const Allocator = std.mem.Allocator;

const AnimationEffect = effects.AnimationEffect;
const AnimationTimeline = timelines.AnimationTimeline;

const Animation = @This();

const Pending = enum { none, play, pause };

_proto: *EventTarget,
_frame: *Frame,
_effect: ?*AnimationEffect = null,
_timeline: ?*AnimationTimeline = null,
_id: []const u8 = "",

_start_time: ?f64 = null,
_hold_time: ?f64 = null,
_playback_rate: f64 = 1,
_pending: Pending = .none,
/// Set once the finished promise and event have been delivered for the
/// current finish; cleared when the animation leaves the finished state.
_finish_notified: bool = false,
_persisted: bool = false,
/// Present in `frame._animations`, i.e. visible to getAnimations().
_listed: bool = false,
/// Bumped on every state change so queued tasks can detect staleness.
_generation: u32 = 0,

_ready: ?js.PromiseResolver.Global = null,
_finished: ?js.PromiseResolver.Global = null,
_on_finish: ?js.Function.Global = null,
_on_cancel: ?js.Function.Global = null,
_on_remove: ?js.Function.Global = null,

pub fn create(effect: ?*AnimationEffect, timeline: ?*AnimationTimeline, frame: *Frame) !*Animation {
    const self = try frame._factory.eventTarget(Animation{
        ._proto = undefined,
        ._frame = frame,
        ._timeline = timeline,
    });
    try self.attach(effect, frame);
    return self;
}

/// new Animation(effect, timeline)
pub fn init(effect: ?*AnimationEffect, timeline: ?js.Value, frame: *Frame) !*Animation {
    const resolved: ?*AnimationTimeline = if (timeline) |value| blk: {
        if (value.isNull()) break :blk null;
        if (value.isUndefined()) break :blk (try timelines.DocumentTimeline.of(frame))._proto;
        const local = frame.js.local orelse return error.NotHandled;
        break :blk try local.jsValueToZig(*AnimationTimeline, value);
    } else (try timelines.DocumentTimeline.of(frame))._proto;
    return create(effect, resolved, frame);
}

pub fn asEventTarget(self: *Animation) *EventTarget {
    return self._proto;
}

fn attach(self: *Animation, effect: ?*AnimationEffect, frame: *Frame) !void {
    if (self._effect) |old| old._animation = null;
    if (effect) |new| {
        if (new._animation) |other| {
            if (other != self) try other.setEffect(null, frame);
        }
        new._animation = self;
    }
    self._effect = effect;
}

fn effectEnd(self: *const Animation) f64 {
    return if (self._effect) |effect| effect._timing.endTime() else 0;
}

fn timelineTime(self: *const Animation) ?f64 {
    return if (self._timeline) |timeline| timeline.now() else null;
}

/// The unclamped time implied by the start time.
fn runningTime(self: *const Animation) ?f64 {
    const start = self._start_time orelse return null;
    const now = self.timelineTime() orelse return null;
    return (now - start) * self._playback_rate;
}

pub fn currentTime(self: *const Animation) ?f64 {
    if (self._hold_time) |hold| return hold;
    const time = self.runningTime() orelse return null;
    if (self._playback_rate > 0) return @min(time, self.effectEnd());
    if (self._playback_rate < 0) return @max(time, 0);
    return time;
}

fn isFinished(self: *const Animation) bool {
    if (self._pending != .none) return false;
    const time = self.currentTime() orelse return false;
    if (self._playback_rate > 0) return time >= self.effectEnd();
    if (self._playback_rate < 0) return time <= 0;
    return false;
}

pub fn getPlayState(self: *const Animation) []const u8 {
    const time = self.currentTime();
    if (time == null and self._start_time == null and self._pending == .none) return "idle";
    if (self._pending == .pause or (self._start_time == null and self._pending != .play)) return "paused";
    return if (self.isFinished()) "finished" else "running";
}

/// Keep the current time fixed across a change of rate or direction.
fn seek(self: *Animation, time: f64) void {
    const now = self.timelineTime();
    if (self._hold_time != null or self._start_time == null or now == null or self._playback_rate == 0) {
        self._hold_time = time;
        if (self._playback_rate == 0 and self._pending == .none) self._start_time = now;
        return;
    }
    self._start_time = now.? - time / self._playback_rate;
}

fn local_(frame: *Frame) !*const js.Local {
    return frame.js.local orelse error.NotHandled;
}

/// Reconcile events, listing and timers with the current state, then settle
/// promises. Resolving may run script synchronously, so it always comes last.
fn update(self: *Animation, local: *const js.Local) !void {
    return self.updateResolving(local, false);
}

fn updateResolving(self: *Animation, local: *const js.Local, resolve_ready: bool) !void {
    self._generation +%= 1;

    const finished = self.isFinished();
    var resolve_finished = false;
    if (finished) {
        if (!self._finish_notified) {
            self._finish_notified = true;
            self._hold_time = self.currentTime();
            resolve_finished = true;
            try self.queueEvent(.finish);
        }
    } else if (self._finish_notified) {
        self._finish_notified = false;
        self._finished = null;
    }
    try self.syncListing();
    if (!finished) try self.scheduleNext();

    const ready = if (resolve_ready) self._ready else null;
    const done = if (resolve_finished) self._finished else null;
    if (ready) |resolver| local.toLocal(resolver).resolve("Animation.ready", self);
    if (done) |resolver| local.toLocal(resolver).resolve("Animation.finished", self);
}

fn scheduleNext(self: *Animation) !void {
    if (self._pending != .none) return self.schedule(.ready, 0);
    if (self._start_time == null or self._playback_rate == 0) return;
    const time = self.currentTime() orelse return;
    const goal: f64 = if (self._playback_rate > 0) self.effectEnd() else 0;
    const remaining = (goal - time) / self._playback_rate;
    // Infinite effects never finish.
    if (!std.math.isFinite(remaining)) return;
    const delay = std.math.clamp(@ceil(remaining), 0, std.math.maxInt(u31));
    try self.schedule(.tick, @intFromFloat(delay));
}

fn syncListing(self: *Animation) !void {
    const fills = if (self._effect) |effect| effect._timing.fillsForwards() else false;
    const visible = !std.mem.eql(u8, self.getPlayState(), "idle") and (!self.isFinished() or fills or self._persisted);
    if (visible == self._listed) return;
    const list = &self._frame._animations;
    if (visible) {
        try list.append(self._frame.arena, self);
    } else if (std.mem.indexOfScalar(*Animation, list.items, self)) |index| {
        _ = list.orderedRemove(index);
    }
    self._listed = visible;
}

const Task = struct {
    animation: *Animation,
    arena: Allocator,
    kind: Kind,
    generation: u32,
    current_time: ?f64,
    timeline_time: ?f64,

    const Kind = enum { ready, tick, finish, cancel };

    fn run(ctx: *anyopaque) !?u32 {
        const self: *Task = @ptrCast(@alignCast(ctx));
        const animation = self.animation;
        defer animation._frame.releaseArena(self.arena);

        var scope: js.Local.Scope = undefined;
        animation._frame.js.localScope(&scope);
        defer scope.deinit();

        switch (self.kind) {
            .ready => if (self.generation == animation._generation) try animation.completePending(&scope.local),
            .tick => if (self.generation == animation._generation) try animation.update(&scope.local),
            .finish, .cancel => try animation.fire(self, &scope.local),
        }
        return null;
    }

    fn finalize(ctx: *anyopaque) void {
        const self: *Task = @ptrCast(@alignCast(ctx));
        self.animation._frame.releaseArena(self.arena);
    }
};

fn schedule(self: *Animation, kind: Task.Kind, delay: u32) !void {
    const frame = self._frame;
    const arena = try frame.getArena(.tiny, "Animation.task");
    errdefer frame.releaseArena(arena);

    const task = try arena.create(Task);
    task.* = .{
        .animation = self,
        .arena = arena,
        .kind = kind,
        .generation = self._generation,
        .current_time = self.currentTime(),
        .timeline_time = self.timelineTime(),
    };
    try frame.js.scheduler.add(task, Task.run, delay, .{ .name = "Animation", .finalizer = Task.finalize });
}

fn queueEvent(self: *Animation, kind: Task.Kind) !void {
    try self.schedule(kind, 0);
}

fn completePending(self: *Animation, local: *const js.Local) !void {
    const now = self.timelineTime() orelse return;
    switch (self._pending) {
        .none => return,
        .play => {
            const hold = self._hold_time orelse 0;
            if (self._playback_rate == 0) {
                self._start_time = now;
            } else {
                self._start_time = now - hold / self._playback_rate;
                self._hold_time = null;
            }
        },
        .pause => self._start_time = null,
    }
    self._pending = .none;
    try self.updateResolving(local, true);
}

fn fire(self: *Animation, task: *const Task, local: *const js.Local) !void {
    const frame = self._frame;
    const name: []const u8 = if (task.kind == .finish) "finish" else "cancel";
    const handler = if (task.kind == .finish) self._on_finish else self._on_cancel;
    const target = self.asEventTarget();
    if (!frame._event_manager.hasDirectListeners(target, name, handler)) return;

    const event = try AnimationPlaybackEvent.init(name, .{
        .currentTime = if (task.current_time) |time| try (try local.zigValueToJs(time, .{})).temp() else null,
        .timelineTime = if (task.timeline_time) |time| try (try local.zigValueToJs(time, .{})).temp() else null,
    }, frame._page);
    event.asEvent()._is_trusted = true;
    // Drop the creator reference held by the script constructor path.
    defer event.asEvent().releaseRef(frame._page);
    try frame._event_manager.dispatchDirect(target, event.asEvent(), handler, .{ .context = "Animation" });
}

pub fn play(self: *Animation, frame: *Frame) !void {
    const local = try local_(frame);
    const end = self.effectEnd();
    const time = self.currentTime();
    const rate = self._playback_rate;

    var rewind: ?f64 = null;
    if (rate > 0 and (time == null or time.? < 0 or time.? >= end)) {
        rewind = 0;
    } else if (rate < 0 and (time == null or time.? <= 0 or time.? > end)) {
        if (std.math.isInf(end)) return error.InvalidStateError;
        rewind = end;
    } else if (rate == 0 and time == null) {
        rewind = 0;
    }

    // Already playing: nothing to restart.
    if (rewind == null and self._pending == .none and self._start_time != null) return;

    const hold = rewind orelse time.?;
    if (self._pending == .none) self._ready = null;
    self._hold_time = hold;
    self._start_time = null;
    self._pending = .play;
    try self.update(local);
}

pub fn pause(self: *Animation, frame: *Frame) !void {
    const local = try local_(frame);
    if (std.mem.eql(u8, self.getPlayState(), "paused")) return;
    const time = self.currentTime() orelse blk: {
        if (self._playback_rate >= 0) break :blk @as(f64, 0);
        const end = self.effectEnd();
        if (std.math.isInf(end)) return error.InvalidStateError;
        break :blk end;
    };
    if (self._pending == .none) self._ready = null;
    self._hold_time = time;
    self._start_time = null;
    self._pending = .pause;
    try self.update(local);
}

pub fn finish(self: *Animation, frame: *Frame) !void {
    const local = try local_(frame);
    const rate = self._playback_rate;
    const end = self.effectEnd();
    if (rate == 0 or (rate > 0 and std.math.isInf(end))) return error.InvalidStateError;

    const limit: f64 = if (rate > 0) end else 0;
    if (self.timelineTime()) |now| self._start_time = now - limit / rate;
    self._hold_time = limit;
    const was_pending = self._pending != .none;
    self._pending = .none;
    try self.updateResolving(local, was_pending);
}

/// Reject a promise nobody may be listening to, without reporting it.
fn abortPromise(local: *const js.Local, resolver: js.PromiseResolver.Global) !void {
    const handle = local.toLocal(resolver);
    const silence = try local.compileFunction("promise.catch(() => {});", &.{"promise"}, &.{});
    try silence.call(void, .{handle.promise()});
    handle.rejectError("Animation.cancel", .{ .dom_exception = .{ .err = error.AbortError } });
}

pub fn cancel(self: *Animation, frame: *Frame) !void {
    const local = try local_(frame);
    if (std.mem.eql(u8, self.getPlayState(), "idle")) return;

    // Settle all state before rejecting: rejection may run script.
    const ready = if (self._pending != .none) self._ready else null;
    if (ready != null) self._ready = null;
    const finished = if (self._finish_notified) null else self._finished;
    self._finished = null;
    self._pending = .none;
    self._finish_notified = false;
    self._hold_time = null;
    self._start_time = null;
    self._generation +%= 1;
    try self.syncListing();
    try self.queueEvent(.cancel);
    if (ready) |resolver| try abortPromise(local, resolver);
    if (finished) |resolver| try abortPromise(local, resolver);
}

pub fn reverse(self: *Animation, frame: *Frame) !void {
    if (self._timeline == null) return error.InvalidStateError;
    const rate = self._playback_rate;
    const hold = self._hold_time;
    const start = self._start_time;
    const time = self.currentTime();
    if (time) |t| {
        self._hold_time = t;
        self._start_time = null;
    }
    self._playback_rate = -rate;
    self.play(frame) catch |err| {
        self._playback_rate = rate;
        self._hold_time = hold;
        self._start_time = start;
        return err;
    };
}

pub fn updatePlaybackRate(self: *Animation, rate: f64, frame: *Frame) !void {
    const local = try local_(frame);
    const time = self.currentTime();
    self._playback_rate = rate;
    if (time) |t| self.seek(t);
    try self.update(local);
}

pub fn timingChanged(self: *Animation, frame: *Frame) !void {
    const local = try local_(frame);
    // A finished animation whose effect grew resumes from the held time.
    if (self._finish_notified and self._start_time != null) {
        self._hold_time = null;
    }
    try self.update(local);
}

pub fn getCurrentTime(self: *const Animation) ?f64 {
    return self.currentTime();
}

pub fn setCurrentTime(self: *Animation, value: ?f64, frame: *Frame) !void {
    const local = try local_(frame);
    const time = value orelse {
        if (self.currentTime() != null) return error.TypeError;
        return;
    };
    const was_pausing = self._pending == .pause;
    if (was_pausing) {
        self._hold_time = time;
        self._start_time = null;
        self._pending = .none;
    } else {
        // Leaving the end of a finished animation releases the held time.
        if (self._start_time != null and self._pending == .none) self._hold_time = null;
        self.seek(time);
    }
    try self.updateResolving(local, was_pausing);
}

pub fn getStartTime(self: *const Animation) ?f64 {
    return self._start_time;
}

pub fn setStartTime(self: *Animation, value: ?f64, frame: *Frame) !void {
    const local = try local_(frame);
    const previous = self.currentTime();
    self._start_time = value;
    self._hold_time = if (value == null) previous else null;
    const was_pending = self._pending != .none;
    self._pending = .none;
    try self.updateResolving(local, was_pending);
}

pub fn getPlaybackRate(self: *const Animation) f64 {
    return self._playback_rate;
}

pub fn getPending(self: *const Animation) bool {
    return self._pending != .none;
}

pub fn getReady(self: *Animation, frame: *Frame) !js.Promise {
    const local = try local_(frame);
    if (self._ready) |resolver| return local.toLocal(resolver).promise();
    const resolver = local.createPromiseResolver();
    self._ready = try resolver.persist();
    const promise = resolver.promise();
    if (self._pending == .none) resolver.resolve("Animation.ready", self);
    return promise;
}

pub fn getFinished(self: *Animation, frame: *Frame) !js.Promise {
    const local = try local_(frame);
    if (self._finished) |resolver| return local.toLocal(resolver).promise();
    const resolver = local.createPromiseResolver();
    self._finished = try resolver.persist();
    const promise = resolver.promise();
    if (self._finish_notified) resolver.resolve("Animation.finished", self);
    return promise;
}

pub fn getId(self: *const Animation) []const u8 {
    return self._id;
}
pub fn setId(self: *Animation, id: []const u8, frame: *Frame) !void {
    self._id = try frame.dupeString(id);
}

pub fn getEffect(self: *const Animation) ?*AnimationEffect {
    return self._effect;
}
pub fn setEffect(self: *Animation, effect: ?*AnimationEffect, frame: *Frame) anyerror!void {
    try self.attach(effect, frame);
    try self.timingChanged(frame);
}

pub fn getTimeline(self: *const Animation) ?*AnimationTimeline {
    return self._timeline;
}
pub fn setTimeline(self: *Animation, timeline: ?*AnimationTimeline, frame: *Frame) !void {
    const local = try local_(frame);
    self._timeline = timeline;
    try self.update(local);
}

pub fn getReplaceState(self: *const Animation) []const u8 {
    return if (self._persisted) "persisted" else "active";
}

pub fn persist(self: *Animation) !void {
    self._persisted = true;
    try self.syncListing();
}

pub fn commitStyles(self: *Animation, frame: *Frame) !void {
    const effect = self._effect orelse return error.NoModificationAllowed;
    switch (effect._type) {
        .keyframe => |keyframe| try keyframe.commit(frame),
    }
}

pub fn getOnFinish(self: *const Animation) ?js.Function.Global {
    return self._on_finish;
}
pub fn setOnFinish(self: *Animation, callback: ?js.Function.Global) void {
    self._on_finish = callback;
}
pub fn getOnCancel(self: *const Animation) ?js.Function.Global {
    return self._on_cancel;
}
pub fn setOnCancel(self: *Animation, callback: ?js.Function.Global) void {
    self._on_cancel = callback;
}
pub fn getOnRemove(self: *const Animation) ?js.Function.Global {
    return self._on_remove;
}
pub fn setOnRemove(self: *Animation, callback: ?js.Function.Global) void {
    self._on_remove = callback;
}

/// The element this animation is currently affecting.
fn targetElement(self: *const Animation) ?*Element {
    const effect = self._effect orelse return null;
    return switch (effect._type) {
        .keyframe => |keyframe| keyframe._target,
    };
}

/// getAnimations(): relevant animations in creation order, optionally limited
/// to one element (and its subtree).
pub fn relevant(scope: ?*Element, subtree: bool, frame: *Frame) ![]const *Animation {
    var result: std.ArrayList(*Animation) = .empty;
    for (frame._animations.items) |animation| {
        const target = animation.targetElement() orelse continue;
        if (!target.asNode().isConnected()) continue;
        if (scope) |element| {
            const matches = if (subtree) element.asNode().contains(target.asNode()) else element == target;
            if (!matches) continue;
        }
        try result.append(frame.call_arena, animation);
    }
    return result.items;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Animation);

    pub const Meta = struct {
        pub const name = "Animation";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const Prototype = EventTarget;
    pub const constructor = bridge.constructor(Animation.init, .{});
    pub const play = bridge.function(Animation.play, .{ .dom_exception = true });
    pub const pause = bridge.function(Animation.pause, .{ .dom_exception = true });
    pub const cancel = bridge.function(Animation.cancel, .{});
    pub const finish = bridge.function(Animation.finish, .{ .dom_exception = true });
    pub const reverse = bridge.function(Animation.reverse, .{ .dom_exception = true });
    pub const updatePlaybackRate = bridge.function(Animation.updatePlaybackRate, .{});
    pub const persist = bridge.function(Animation.persist, .{});
    pub const commitStyles = bridge.function(Animation.commitStyles, .{ .dom_exception = true });
    pub const id = bridge.accessor(Animation.getId, Animation.setId, .{});
    pub const playState = bridge.accessor(Animation.getPlayState, null, .{});
    pub const replaceState = bridge.accessor(Animation.getReplaceState, null, .{});
    pub const pending = bridge.accessor(Animation.getPending, null, .{});
    pub const playbackRate = bridge.accessor(Animation.getPlaybackRate, Animation.updatePlaybackRate, .{});
    pub const currentTime = bridge.accessor(Animation.getCurrentTime, Animation.setCurrentTime, .{});
    pub const startTime = bridge.accessor(Animation.getStartTime, Animation.setStartTime, .{});
    pub const finished = bridge.accessor(Animation.getFinished, null, .{});
    pub const ready = bridge.accessor(Animation.getReady, null, .{});
    pub const effect = bridge.accessor(Animation.getEffect, Animation.setEffect, .{});
    pub const timeline = bridge.accessor(Animation.getTimeline, Animation.setTimeline, .{});
    pub const onfinish = bridge.accessor(Animation.getOnFinish, Animation.setOnFinish, .{});
    pub const oncancel = bridge.accessor(Animation.getOnCancel, Animation.setOnCancel, .{});
    pub const onremove = bridge.accessor(Animation.getOnRemove, Animation.setOnRemove, .{});
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: Animation" {
    try testing.htmlRunner("animation/animation.html", .{});
}
