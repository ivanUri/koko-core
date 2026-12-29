//! CSS Transitions and CSS Animations events without a compositor.
//! https://drafts.csswg.org/css-transitions/#transition-events
//! https://drafts.csswg.org/css-animations/#events
//!
//! After a batch of DOM mutations the computed style of affected elements is
//! compared with what was seen before. A changed value of a transitioned
//! property, or a newly applied animation name, schedules the matching events
//! at the times given by the declared durations and delays.
//!
//! Approximation: an element mutated before any value was recorded for it is
//! assumed to have changed, so that script waiting for the end event proceeds.

const std = @import("std");
const js = @import("../js/js.zig");
const Frame = @import("Frame.zig");
const Node = @import("../webapi/modules/dom/Node.zig");
const Element = @import("../webapi/modules/dom/Element.zig");
const Event = @import("../webapi/modules/event/Event.zig");
const AnimationEvent = @import("../webapi/modules/event/AnimationEvent.zig");
const TransitionEvent = @import("../webapi/modules/event/data/TransitionEvent.zig");

const log = @import("../../support/log.zig");
const Allocator = std.mem.Allocator;
const whitespace = &std.ascii.whitespace;

const max_states = 2048;
const max_walk = 2048;
const max_list = 32;

/// Why an element is being looked at.
pub const Change = packed struct {
    inserted: bool = false,
    mutated: bool = false,
};

const Track = struct {
    /// Property name (transitions) or animation name.
    name: []const u8,
    /// Hash of the last computed value; unused for animations.
    value: u64 = 0,
    generation: u32 = 0,
    running: bool = false,
    present: bool = true,
};

const State = struct {
    transitions: std.ArrayListUnmanaged(Track) = .empty,
    animations: std.ArrayListUnmanaged(Track) = .empty,
};

pub const Motion = struct {
    pending: std.AutoArrayHashMapUnmanaged(*Element, Change) = .empty,
    states: std.AutoArrayHashMapUnmanaged(*Element, State) = .empty,
    scheduled: bool = false,
    /// Some stylesheet mentions transitions or animations.
    declared: bool = false,
    document: ?*anyopaque = null,

    pub fn noteStylesheet(self: *Motion, css: []const u8) void {
        if (self.declared) return;
        self.declared = mentionsMotion(css);
    }
};

fn mentionsMotion(css: []const u8) bool {
    return std.mem.indexOf(u8, css, "transition") != null or std.mem.indexOf(u8, css, "animation") != null;
}

/// In the document, directly or through a shadow tree.
pub fn rendered(element: *Element) bool {
    const node = element.asNode();
    // `Node.isConnected()` already follows a ShadowRoot to its host, so a
    // connected shadow tree is included here. `isInShadowTree()` alone is not
    // enough: it also returns true after the host has been detached. Passing
    // such nodes to Stylo publishes a style identity for a document that no
    // longer owns the rendered tree and can leave CSS motion work holding a
    // stale DOM node across the next layout turn.
    return node.isConnected();
}

/// Record that `element` was inserted or had an attribute changed.
pub fn touch(frame: *Frame, element: *Element, change: Change) !void {
    const motion = &frame._css_motion;
    const document: *anyopaque = frame.document;
    if (motion.document != document) {
        // Keys belong to the replaced document.
        motion.pending = .empty;
        motion.states = .empty;
        motion.scheduled = false;
        motion.document = document;
    }
    const gop = try motion.pending.getOrPut(frame.arena, element);
    if (!gop.found_existing) gop.value_ptr.* = .{};
    gop.value_ptr.inserted = gop.value_ptr.inserted or change.inserted;
    gop.value_ptr.mutated = gop.value_ptr.mutated or change.mutated;

    if (motion.scheduled) return;
    try frame.js.scheduler.add(frame, deliver, 0, .{ .name = "css.motion" });
    motion.scheduled = true;
}

fn deliver(ctx: *anyopaque) !?u32 {
    const frame: *Frame = @ptrCast(@alignCast(ctx));
    const motion = &frame._css_motion;
    motion.scheduled = false;
    if (frame._realm_state != .active or motion.document != @as(*anyopaque, frame.document)) return null;

    const arena = try frame.getArena(.small, "css.motion");
    defer frame.releaseArena(arena);

    // Selectors can restyle descendants of a changed element, and siblings or
    // unrelated elements that were already tracked.
    var targets: std.AutoArrayHashMapUnmanaged(*Element, Change) = .empty;
    var any_mutation = false;
    for (motion.pending.keys(), motion.pending.values()) |element, change| {
        any_mutation = any_mutation or change.mutated;
        try walk(element, change, &targets, arena);
    }
    motion.pending.clearRetainingCapacity();
    if (any_mutation) {
        for (motion.states.keys()) |element| {
            const gop = try targets.getOrPut(arena, element);
            if (!gop.found_existing) gop.value_ptr.* = .{};
        }
    }

    _ = frame.styleEngine().prepareForLayout();
    // Evaluation only reads the DOM; events are scheduled, not dispatched.
    frame.styleEngine().setReadBatch(true);
    defer frame.styleEngine().setReadBatch(false);
    for (targets.keys(), targets.values()) |element, change| {
        if (!motion.declared) {
            const inline_style = element.getAttributeSafe(comptime .wrap("style")) orelse continue;
            if (!mentionsMotion(inline_style)) continue;
        }
        evaluate(frame, element, change) catch |err| {
            log.debug(.frame, "css.motion.evaluate", .{ .err = err });
        };
    }
    return null;
}

fn walk(root: *Element, change: Change, targets: *std.AutoArrayHashMapUnmanaged(*Element, Change), arena: Allocator) !void {
    var stack: std.ArrayList(*Element) = .empty;
    try stack.append(arena, root);
    while (stack.pop()) |element| {
        if (targets.count() >= max_walk) return;
        const gop = try targets.getOrPut(arena, element);
        const is_root = element == root;
        if (!gop.found_existing) gop.value_ptr.* = .{};
        gop.value_ptr.inserted = gop.value_ptr.inserted or change.inserted;
        if (is_root) {
            gop.value_ptr.mutated = gop.value_ptr.mutated or change.mutated;
        } else if (gop.found_existing) continue;

        var child = element.asNode().firstChild();
        while (child) |node| : (child = node.nextSibling()) {
            if (node.is(Element)) |descendant| try stack.append(arena, descendant);
        }
    }
}

/// A computed value, valid until the next call with the same buffer.
fn computed(frame: *Frame, element: *Element, property: []const u8, buffer: []u8) []const u8 {
    const id = frame.styleNodeId(element.asNode());
    const result = frame.styleEngine().computedValue(id, property, buffer);
    if (!result.isOk()) return "";
    return buffer[0..result.bytes_written];
}

/// Split a computed list value into `out`, returning the used part.
fn list(value: []const u8, out: *[max_list][]const u8) []const []const u8 {
    var count: usize = 0;
    var depth: usize = 0;
    var start: usize = 0;
    for (value, 0..) |c, i| {
        if (c == '(') depth += 1;
        if (c == ')') depth -|= 1;
        if (c == ',' and depth == 0 and count < max_list) {
            out[count] = std.mem.trim(u8, value[start..i], whitespace);
            count += 1;
            start = i + 1;
        }
    }
    const last = std.mem.trim(u8, value[start..], whitespace);
    if (last.len > 0 and count < max_list) {
        out[count] = last;
        count += 1;
    }
    return out[0..count];
}

/// `250ms` or `0.25s` in milliseconds.
fn milliseconds(value: []const u8) f64 {
    const scale: f64 = if (std.mem.endsWith(u8, value, "ms")) 1 else if (std.mem.endsWith(u8, value, "s")) 1000 else return 0;
    const suffix: usize = if (scale == 1) 2 else 1;
    const number = std.fmt.parseFloat(f64, value[0 .. value.len - suffix]) catch return 0;
    return if (std.math.isFinite(number)) number * scale else 0;
}

fn itemTime(items: []const []const u8, index: usize) f64 {
    return if (items.len == 0) 0 else milliseconds(items[index % items.len]);
}

/// Properties checked for `transition-property: all`.
const common_properties = [_][]const u8{
    "opacity",    "transform",           "visibility",  "width", "height",       "max-height",
    "max-width",  "min-height",          "top",         "left",  "right",        "bottom",
    "margin-top", "margin-left",         "padding-top", "color", "border-color", "background-color",
    "filter",     "background-position",
};

fn expand(property: *const []const u8) []const []const u8 {
    const eql = std.mem.eql;
    if (eql(u8, property.*, "all")) return &common_properties;
    if (eql(u8, property.*, "margin")) return &.{ "margin-top", "margin-right", "margin-bottom", "margin-left" };
    if (eql(u8, property.*, "padding")) return &.{ "padding-top", "padding-right", "padding-bottom", "padding-left" };
    if (eql(u8, property.*, "background")) return &.{ "background-color", "background-position" };
    if (eql(u8, property.*, "border")) return &.{ "border-top-color", "border-top-width" };
    return property[0..1];
}

fn find(tracks: []Track, name: []const u8) ?*Track {
    for (tracks) |*track| {
        if (std.mem.eql(u8, track.name, name)) return track;
    }
    return null;
}

fn evaluate(frame: *Frame, element: *Element, change: Change) !void {
    const motion = &frame._css_motion;
    if (!rendered(element)) {
        _ = motion.states.swapRemove(element);
        return;
    }

    var buffers: [5][512]u8 = undefined;
    // No box, no transitions or animations.
    if (std.mem.eql(u8, computed(frame, element, "display", &buffers[0]), "none")) {
        _ = motion.states.swapRemove(element);
        return;
    }

    var names_out: [max_list][]const u8 = undefined;
    var durations_out: [max_list][]const u8 = undefined;
    var delays_out: [max_list][]const u8 = undefined;

    const durations = list(computed(frame, element, "transition-duration", &buffers[0]), &durations_out);
    const delays = list(computed(frame, element, "transition-delay", &buffers[1]), &delays_out);
    var has_transition = false;
    for (0..@max(durations.len, delays.len)) |i| {
        if (itemTime(durations, i) + itemTime(delays, i) > 0) has_transition = true;
    }
    const animation_names = list(computed(frame, element, "animation-name", &buffers[2]), &names_out);
    const has_animation = animation_names.len > 1 or
        (animation_names.len == 1 and !std.mem.eql(u8, animation_names[0], "none"));

    var created = false;
    const state = motion.states.getPtr(element) orelse blk: {
        if (!has_transition and !has_animation) return;
        if (motion.states.count() >= max_states) return;
        try motion.states.put(frame.arena, element, .{});
        created = true;
        break :blk motion.states.getPtr(element).?;
    };

    if (has_transition) {
        var properties_out: [max_list][]const u8 = undefined;
        const properties = list(computed(frame, element, "transition-property", &buffers[3]), &properties_out);
        const assume_changed = created and change.mutated;
        for (properties, 0..) |declared_property, i| {
            const duration = itemTime(durations, i);
            const delay = itemTime(delays, i);
            const is_all = std.mem.eql(u8, declared_property, "all");
            for (expand(&properties[i])) |property| {
                if (std.mem.eql(u8, property, "none")) continue;
                const hash = std.hash.Wyhash.hash(0, computed(frame, element, property, &buffers[4]));
                var changed = false;
                var track = find(state.transitions.items, property);
                if (track) |existing| {
                    changed = existing.value != hash;
                    existing.value = hash;
                } else {
                    try state.transitions.append(frame.arena, .{ .name = try frame.dupeString(property), .value = hash });
                    track = &state.transitions.items[state.transitions.items.len - 1];
                    changed = assume_changed and (!is_all or
                        std.mem.eql(u8, property, "opacity") or std.mem.eql(u8, property, "transform"));
                }
                if (!changed or duration + delay <= 0) continue;
                try startTransition(frame, element, track.?, delay, duration);
            }
        }
    } else {
        state.transitions.clearRetainingCapacity();
    }

    var iterations_out: [max_list][]const u8 = undefined;
    var play_out: [max_list][]const u8 = undefined;
    var animation_durations_out: [max_list][]const u8 = undefined;
    var animation_delays_out: [max_list][]const u8 = undefined;
    for (state.animations.items) |*track| track.present = false;
    if (has_animation) {
        const animation_durations = list(computed(frame, element, "animation-duration", &buffers[0]), &animation_durations_out);
        const animation_delays = list(computed(frame, element, "animation-delay", &buffers[1]), &animation_delays_out);
        const iterations = list(computed(frame, element, "animation-iteration-count", &buffers[3]), &iterations_out);
        const play_states = list(computed(frame, element, "animation-play-state", &buffers[4]), &play_out);
        for (animation_names, 0..) |name, i| {
            if (std.mem.eql(u8, name, "none")) continue;
            if (find(state.animations.items, name)) |existing| {
                existing.present = true;
                continue;
            }
            // A paused animation starts when it is first seen running.
            if (play_states.len > 0 and std.mem.eql(u8, play_states[i % play_states.len], "paused")) continue;
            try state.animations.append(frame.arena, .{ .name = try frame.dupeString(name) });
            const track = &state.animations.items[state.animations.items.len - 1];
            const count: f64 = if (iterations.len == 0)
                1
            else if (std.mem.eql(u8, iterations[i % iterations.len], "infinite"))
                std.math.inf(f64)
            else
                std.fmt.parseFloat(f64, iterations[i % iterations.len]) catch 1;
            try startAnimation(frame, element, track, itemTime(animation_delays, i), itemTime(animation_durations, i), count);
        }
    }
    var index: usize = state.animations.items.len;
    while (index > 0) {
        index -= 1;
        const track = state.animations.items[index];
        if (track.present) continue;
        if (track.running) try schedule(frame, element, .animation_cancel, track.name, 0, 0, 0);
        _ = state.animations.swapRemove(index);
    }
}

fn startTransition(frame: *Frame, element: *Element, track: *Track, delay: f64, duration: f64) !void {
    if (track.running) try schedule(frame, element, .transition_cancel, track.name, 0, 0, 0);
    track.generation +%= 1;
    track.running = true;
    try schedule(frame, element, .transition_run, track.name, track.generation, 0, 0);
    try schedule(frame, element, .transition_start, track.name, track.generation, delay, 0);
    try schedule(frame, element, .transition_end, track.name, track.generation, delay + duration, duration);
}

fn startAnimation(frame: *Frame, element: *Element, track: *Track, delay: f64, duration: f64, count: f64) !void {
    track.generation +%= 1;
    track.running = true;
    try schedule(frame, element, .animation_start, track.name, track.generation, delay, 0);
    const active = if (duration == 0 or count == 0) 0 else duration * count;
    // Infinite animations never end.
    if (std.math.isFinite(active)) {
        try schedule(frame, element, .animation_end, track.name, track.generation, delay + active, active);
    }
}

const Kind = enum {
    transition_run,
    transition_start,
    transition_end,
    transition_cancel,
    animation_start,
    animation_end,
    animation_cancel,

    fn eventName(self: Kind) []const u8 {
        return switch (self) {
            .transition_run => "transitionrun",
            .transition_start => "transitionstart",
            .transition_end => "transitionend",
            .transition_cancel => "transitioncancel",
            .animation_start => "animationstart",
            .animation_end => "animationend",
            .animation_cancel => "animationcancel",
        };
    }

    fn isTransition(self: Kind) bool {
        return switch (self) {
            .transition_run, .transition_start, .transition_end, .transition_cancel => true,
            else => false,
        };
    }
};

/// One queued event. Owns its arena until it runs or is cancelled.
const Task = struct {
    frame: *Frame,
    arena: Allocator,
    element: *Element,
    document: *anyopaque,
    kind: Kind,
    name: []const u8,
    generation: u32,
    elapsed_seconds: f64,

    fn run(ctx: *anyopaque) !?u32 {
        const self: *Task = @ptrCast(@alignCast(ctx));
        const frame = self.frame;
        defer frame.releaseArena(self.arena);
        if (frame._realm_state != .active or self.document != @as(*anyopaque, frame.document)) return null;
        if (!rendered(self.element) or !self.current()) return null;
        try self.fire();
        return null;
    }

    /// False when the transition or animation was replaced or removed.
    fn current(self: *const Task) bool {
        if (self.kind == .transition_cancel or self.kind == .animation_cancel) return true;
        const state = self.frame._css_motion.states.getPtr(self.element) orelse return false;
        const tracks = if (self.kind.isTransition()) state.transitions.items else state.animations.items;
        const track = find(tracks, self.name) orelse return false;
        if (track.generation != self.generation) return false;
        if (self.kind == .transition_end or self.kind == .animation_end) track.running = false;
        return true;
    }

    fn fire(self: *const Task) !void {
        const frame = self.frame;
        var scope: js.Local.Scope = undefined;
        frame.js.localScope(&scope);
        defer scope.deinit();

        const event: *Event = if (self.kind.isTransition())
            (try TransitionEvent.init(self.kind.eventName(), .{
                .bubbles = true,
                .propertyName = self.name,
                .elapsedTime = self.elapsed_seconds,
            }, frame._page)).asEvent()
        else
            (try AnimationEvent.init(self.kind.eventName(), .{
                .bubbles = true,
                .animationName = self.name,
                .elapsedTime = self.elapsed_seconds,
            }, frame)).asEvent();
        event._is_trusted = true;
        // `init` is the script constructor: it leaves the creator holding a
        // reference. Drop it, or an event nothing listens to is never freed.
        defer event.releaseRef(frame._page);
        try frame._event_manager.dispatch(self.element.asNode().asEventTarget(), event);
    }

    fn finalize(ctx: *anyopaque) void {
        const self: *Task = @ptrCast(@alignCast(ctx));
        self.frame.releaseArena(self.arena);
    }
};

fn schedule(frame: *Frame, element: *Element, kind: Kind, name: []const u8, generation: u32, delay_ms: f64, elapsed_ms: f64) !void {
    const arena = try frame.getArena(.tiny, "css.motion.event");
    errdefer frame.releaseArena(arena);
    const task = try arena.create(Task);
    task.* = .{
        .frame = frame,
        .arena = arena,
        .element = element,
        .document = frame.document,
        .kind = kind,
        .name = name,
        .generation = generation,
        .elapsed_seconds = elapsed_ms / 1000,
    };
    const delay: u32 = @intFromFloat(std.math.clamp(@ceil(delay_ms), 0, std.math.maxInt(u31)));
    try frame.js.scheduler.add(task, Task.run, delay, .{ .name = "css.motion.event", .finalizer = Task.finalize });
}
