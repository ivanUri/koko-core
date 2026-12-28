// Generic Sensor shared state and WebIDL surface.
//
// The platform sensor provider is deliberately not embedded here. This module
// owns the Web API lifecycle and keeps readings nullable until a provider
// publishes a reading, so callers never observe fabricated hardware data.

const std = @import("std");
const js = @import("../../../js/js.zig");
const EventTarget = @import("../event/EventTarget.zig");

const Sensor = @This();

_proto: *EventTarget,
_activated: bool = false,
_has_reading: bool = false,
_timestamp: ?f64 = null,
_frequency: f64 = 60.0,
_values: [3]?f64 = .{ null, null, null },
_biases: [3]?f64 = .{ null, null, null },
_on_activate: ?js.Function.Global = null,
_on_error: ?js.Function.Global = null,
_on_reading: ?js.Function.Global = null,

pub const Options = struct {
    frequency: f64 = 60.0,
};

pub const InitDictionary = js.WebIDLDictionary.Argument(Options, &.{&.{"frequency"}});

pub fn asEventTarget(self: *Sensor) *EventTarget {
    return self._proto;
}

pub fn configure(self: *Sensor, frequency: f64) !void {
    if (!std.math.isFinite(frequency) or frequency <= 0.0) return error.RangeError;
    self._frequency = frequency;
}

pub fn getFrequency(self: *const Sensor) f64 {
    return self._frequency;
}

pub fn getActivated(self: *const Sensor) bool {
    return self._activated;
}

pub fn getHasReading(self: *const Sensor) bool {
    return self._has_reading;
}

pub fn getTimestamp(self: *const Sensor) ?f64 {
    return self._timestamp;
}

pub fn getOnActivate(self: *const Sensor) ?js.Function.Global {
    return self._on_activate;
}

pub fn setOnActivate(self: *Sensor, callback: ?js.Function.Global) void {
    self._on_activate = callback;
}

pub fn getOnError(self: *const Sensor) ?js.Function.Global {
    return self._on_error;
}

pub fn setOnError(self: *Sensor, callback: ?js.Function.Global) void {
    self._on_error = callback;
}

pub fn getOnReading(self: *const Sensor) ?js.Function.Global {
    return self._on_reading;
}

pub fn setOnReading(self: *Sensor, callback: ?js.Function.Global) void {
    self._on_reading = callback;
}

pub fn start(self: *Sensor) void {
    self._activated = true;
}

pub fn stop(self: *Sensor) void {
    self._activated = false;
    self.clearReading();
}

/// Host sensor providers use this transition once a real sample is available.
/// It is intentionally explicit: constructing or starting a sensor never
/// creates a synthetic reading.
pub fn publishReading(self: *Sensor, values: [3]f64, timestamp: f64) void {
    self._values = .{ values[0], values[1], values[2] };
    self._biases = .{ null, null, null };
    self._timestamp = timestamp;
    self._has_reading = true;
}

pub fn publishUncalibratedReading(self: *Sensor, values: [3]f64, biases: [3]f64, timestamp: f64) void {
    self._values = .{ values[0], values[1], values[2] };
    self._biases = .{ biases[0], biases[1], biases[2] };
    self._timestamp = timestamp;
    self._has_reading = true;
}

pub fn clearReading(self: *Sensor) void {
    self._values = .{ null, null, null };
    self._biases = .{ null, null, null };
    self._timestamp = null;
    self._has_reading = false;
}

pub fn getAxis(self: *const Sensor, index: usize) ?f64 {
    return self._values[index];
}

pub fn getBias(self: *const Sensor, index: usize) ?f64 {
    return self._biases[index];
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Sensor);

    pub const Meta = struct {
        pub const name = "Sensor";
        pub const exposure_contexts = &.{ "DedicatedWorker", "Window" };
        pub const secure_context = true;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };

    pub const Prototype = EventTarget;

    pub const activated = bridge.accessor(Sensor.getActivated, null, .{});
    pub const hasReading = bridge.accessor(Sensor.getHasReading, null, .{});
    pub const onactivate = bridge.accessor(Sensor.getOnActivate, Sensor.setOnActivate, .{});
    pub const onerror = bridge.accessor(Sensor.getOnError, Sensor.setOnError, .{});
    pub const onreading = bridge.accessor(Sensor.getOnReading, Sensor.setOnReading, .{});
    pub const timestamp = bridge.accessor(Sensor.getTimestamp, null, .{});
    pub const start = bridge.function(Sensor.start, .{});
    pub const stop = bridge.function(Sensor.stop, .{});
};
