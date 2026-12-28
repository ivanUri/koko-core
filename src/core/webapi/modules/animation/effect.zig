//! AnimationEffect and KeyframeEffect.

const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const Element = @import("../dom/Element.zig");
const Animation = @import("Animation.zig");
const timing_model = @import("timing.zig");
const keyframes = @import("keyframes.zig");

const Timing = timing_model.Timing;

pub fn registerTypes() []const type {
    return &.{ AnimationEffect, KeyframeEffect };
}

fn string(value: js.Value, frame: *Frame) ![]const u8 {
    const local = frame.js.local orelse return error.NotHandled;
    return frame.dupeString(try local.jsValueToZig([]const u8, value));
}

fn keyword(comptime T: type, value: js.Value, frame: *Frame) !T {
    return std.meta.stringToEnum(T, try string(value, frame)) orelse error.TypeError;
}

fn finite(value: js.Value) !f64 {
    const result = try value.toF64();
    if (!std.math.isFinite(result)) return error.TypeError;
    return result;
}

fn nonNegative(value: js.Value) !f64 {
    const result = try value.toF64();
    if (std.math.isNan(result) or result < 0) return error.TypeError;
    return result;
}

/// Apply the members of an OptionalEffectTiming (or a bare duration) to `base`.
pub fn mergeTiming(base: Timing, options: ?js.Value, frame: *Frame) !Timing {
    var result = base;
    const value = options orelse return result;
    if (value.isNull() or value.isUndefined()) return result;
    if (value.isNumber()) {
        result.duration = try nonNegative(value);
        return result;
    }
    if (!value.isObject()) return error.TypeError;
    const object = value.toObject();

    const delay = try object.get("delay");
    if (!delay.isUndefined()) result.delay = try finite(delay);
    const end_delay = try object.get("endDelay");
    if (!end_delay.isUndefined()) result.end_delay = try finite(end_delay);
    const fill = try object.get("fill");
    if (!fill.isUndefined()) result.fill = try keyword(timing_model.Fill, fill, frame);
    const iteration_start = try object.get("iterationStart");
    if (!iteration_start.isUndefined()) {
        result.iteration_start = try finite(iteration_start);
        if (result.iteration_start < 0) return error.TypeError;
    }
    const iterations = try object.get("iterations");
    if (!iterations.isUndefined()) result.iterations = try nonNegative(iterations);
    const duration = try object.get("duration");
    if (!duration.isUndefined()) {
        result.duration = if (duration.isNumber())
            try nonNegative(duration)
        else if (std.mem.eql(u8, try string(duration, frame), "auto"))
            null
        else
            return error.TypeError;
    }
    const direction = try object.get("direction");
    if (!direction.isUndefined()) result.direction = try keyword(timing_model.Direction, direction, frame);
    const easing = try object.get("easing");
    if (!easing.isUndefined()) {
        result.easing = try string(easing, frame);
        if (!timing_model.isValidEasing(result.easing)) return error.TypeError;
    }
    return result;
}

pub const AnimationEffect = struct {
    _type: Type,
    _timing: Timing = .{},
    /// The animation currently playing this effect.
    _animation: ?*Animation = null,

    pub const Type = union(enum) {
        keyframe: *KeyframeEffect,
    };

    fn timingObject(self: *const AnimationEffect, frame: *Frame) !js.Object {
        const local = frame.js.local orelse return error.NotHandled;
        const timing = self._timing;
        const object = local.newObject();
        _ = try object.set("delay", timing.delay, .{});
        _ = try object.set("endDelay", timing.end_delay, .{});
        _ = try object.set("fill", @tagName(timing.fill), .{});
        _ = try object.set("iterationStart", timing.iteration_start, .{});
        _ = try object.set("iterations", timing.iterations, .{});
        if (timing.duration) |duration| {
            _ = try object.set("duration", duration, .{});
        } else {
            _ = try object.set("duration", @as([]const u8, "auto"), .{});
        }
        _ = try object.set("direction", @tagName(timing.direction), .{});
        _ = try object.set("easing", timing.easing, .{});
        return object;
    }

    pub fn getTiming(self: *const AnimationEffect, frame: *Frame) !js.Object {
        return self.timingObject(frame);
    }

    pub fn computed(self: *const AnimationEffect) timing_model.Computed {
        const animation = self._animation orelse return .{};
        return timing_model.compute(self._timing, animation.currentTime(), animation._playback_rate);
    }

    pub fn getComputedTiming(self: *const AnimationEffect, frame: *Frame) !js.Object {
        const object = try self.timingObject(frame);
        const timing = self._timing;
        const local_time: ?f64 = if (self._animation) |a| a.currentTime() else null;
        const state = self.computed();
        _ = try object.set("fill", @tagName(if (timing.fill == .auto) .none else timing.fill), .{});
        _ = try object.set("duration", timing.iterationDuration(), .{});
        _ = try object.set("activeDuration", timing.activeDuration(), .{});
        _ = try object.set("endTime", timing.endTime(), .{});
        _ = try object.set("localTime", local_time, .{});
        _ = try object.set("progress", state.progress, .{});
        _ = try object.set("currentIteration", state.current_iteration, .{});
        return object;
    }

    pub fn updateTiming(self: *AnimationEffect, options: ?js.Value, frame: *Frame) !void {
        self._timing = try mergeTiming(self._timing, options, frame);
        if (self._animation) |animation| try animation.timingChanged(frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(AnimationEffect);
        pub const Meta = struct {
            pub const name = "AnimationEffect";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const getTiming = bridge.function(AnimationEffect.getTiming, .{});
        pub const getComputedTiming = bridge.function(AnimationEffect.getComputedTiming, .{});
        pub const updateTiming = bridge.function(AnimationEffect.updateTiming, .{});
    };
};

pub const KeyframeEffect = struct {
    _proto: *AnimationEffect,
    _target: ?*Element,
    _pseudo_element: ?[]const u8 = null,
    _composite: []const u8 = "replace",
    _keyframes: []const keyframes.Keyframe = &.{},

    pub fn create(target: ?*Element, frames: ?js.Value, options: ?js.Value, frame: *Frame) !*KeyframeEffect {
        const self = try frame._factory.create(KeyframeEffect{
            ._proto = undefined,
            ._target = target,
            ._keyframes = try keyframes.parse(frames, frame),
        });
        self._proto = try frame._factory.create(AnimationEffect{ ._type = .{ .keyframe = self } });
        self._proto._timing = try mergeTiming(.{}, options, frame);
        if (options) |value| {
            if (value.isObject()) {
                const object = value.toObject();
                const composite = try object.get("composite");
                if (!composite.isUndefined()) try self.setComposite(try string(composite, frame), frame);
                const pseudo = try object.get("pseudoElement");
                if (!pseudo.isUndefined() and !pseudo.isNull()) self._pseudo_element = try string(pseudo, frame);
            }
        }
        return self;
    }

    /// new KeyframeEffect(target, keyframes, options) or new KeyframeEffect(source)
    pub fn init(first: js.Value, frames: ?js.Value, options: ?js.Value, frame: *Frame) !*KeyframeEffect {
        const local = frame.js.local orelse return error.NotHandled;
        if (first.isNull() or first.isUndefined()) return create(null, frames, options, frame);
        if (frames == null) {
            const source = try local.jsValueToZig(*KeyframeEffect, first);
            const copy = try create(source._target, null, null, frame);
            copy._keyframes = source._keyframes;
            copy._composite = source._composite;
            copy._pseudo_element = source._pseudo_element;
            copy._proto._timing = source._proto._timing;
            return copy;
        }
        return create(try local.jsValueToZig(*Element, first), frames, options, frame);
    }

    pub fn getTarget(self: *const KeyframeEffect) ?*Element {
        return self._target;
    }
    pub fn setTarget(self: *KeyframeEffect, target: ?*Element) void {
        self._target = target;
    }
    pub fn getPseudoElement(self: *const KeyframeEffect) ?[]const u8 {
        return self._pseudo_element;
    }
    pub fn setPseudoElement(self: *KeyframeEffect, pseudo: ?[]const u8, frame: *Frame) !void {
        self._pseudo_element = if (pseudo) |p| try frame.dupeString(p) else null;
    }
    pub fn getComposite(self: *const KeyframeEffect) []const u8 {
        return self._composite;
    }
    pub fn setComposite(self: *KeyframeEffect, composite: []const u8, frame: *Frame) !void {
        for ([_][]const u8{ "replace", "add", "accumulate" }) |known| {
            if (std.mem.eql(u8, composite, known)) {
                self._composite = try frame.dupeString(composite);
                return;
            }
        }
        return error.TypeError;
    }

    pub fn getKeyframes(self: *const KeyframeEffect, frame: *Frame) !js.Array {
        const local = frame.js.local orelse return error.NotHandled;
        var array = local.newArray(@intCast(self._keyframes.len));
        for (self._keyframes, 0..) |keyframe, i| {
            const object = local.newObject();
            _ = try object.set("offset", keyframe.offset, .{});
            _ = try object.set("computedOffset", keyframe.computed_offset, .{});
            _ = try object.set("easing", keyframe.easing, .{});
            _ = try object.set("composite", keyframe.composite, .{});
            for (keyframe.properties) |property| {
                _ = try object.set(property.name, property.value, .{});
            }
            _ = try array.set(@intCast(i), object, .{});
        }
        return array;
    }

    pub fn setKeyframes(self: *KeyframeEffect, frames: ?js.Value, frame: *Frame) !void {
        self._keyframes = try keyframes.parse(frames, frame);
    }

    /// Write the current effect values into the target's inline style.
    pub fn commit(self: *const KeyframeEffect, frame: *Frame) !void {
        const target = self._target orelse return error.NoModificationAllowed;
        if (self._pseudo_element != null) return error.NoModificationAllowed;
        if (!target.asNode().isConnected()) return error.InvalidStateError;
        const progress = self._proto.computed().progress orelse return;

        const owner = target.asNode().ownerFrame(frame);
        const style = try target.getOrCreateStyle(owner);
        for (self._keyframes, 0..) |keyframe, i| {
            for (keyframe.properties) |property| {
                // Visit each property once, at its first keyframe.
                if (declaredBefore(self._keyframes[0..i], property.name)) continue;
                const value = try keyframes.valueAt(self._keyframes, property.name, progress, frame) orelse continue;
                try style.setProperty(try keyframes.cssName(property.name, frame), value, null, owner);
            }
        }
    }

    fn declaredBefore(frames: []const keyframes.Keyframe, name: []const u8) bool {
        for (frames) |keyframe| {
            for (keyframe.properties) |property| {
                if (std.mem.eql(u8, property.name, name)) return true;
            }
        }
        return false;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(KeyframeEffect);
        pub const Meta = struct {
            pub const name = "KeyframeEffect";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(KeyframeEffect.init, .{});
        pub const target = bridge.accessor(KeyframeEffect.getTarget, KeyframeEffect.setTarget, .{});
        pub const pseudoElement = bridge.accessor(KeyframeEffect.getPseudoElement, KeyframeEffect.setPseudoElement, .{});
        pub const composite = bridge.accessor(KeyframeEffect.getComposite, KeyframeEffect.setComposite, .{});
        pub const getKeyframes = bridge.function(KeyframeEffect.getKeyframes, .{});
        pub const setKeyframes = bridge.function(KeyframeEffect.setKeyframes, .{});
    };
};
