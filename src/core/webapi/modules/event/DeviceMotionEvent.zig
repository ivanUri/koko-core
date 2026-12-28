// Behaviour ported from Lightpanda (https://github.com/lightpanda-io/browser),
// Copyright (C) 2023-2026 Lightpanda (Selecy SAS), AGPL-3.0.
// https://w3c.github.io/deviceorientation/#devicemotion
const js = @import("../../../js/js.zig");
const Page = @import("../../../browser/Page.zig");
const Event = @import("Event.zig");
const String = @import("../../../../support/string.zig").String;

const DeviceMotionEvent = @This();

_proto: *Event,
_interval: f64 = 0,

const Options = Event.inheritOptions(DeviceMotionEvent, struct {
    interval: f64 = 0,
});

pub fn init(typ: []const u8, opts_: ?Options, page: *Page) !*DeviceMotionEvent {
    const arena = try page.getArena(.tiny, "DeviceMotionEvent");
    errdefer page.releaseArena(arena);
    const opts = opts_ orelse Options{};
    const type_string = try String.init(arena, typ, .{});
    const event = try page.factory.event(arena, type_string, DeviceMotionEvent{
        ._proto = undefined,
        ._interval = opts.interval,
    });
    Event.populatePrototypes(event, opts, false);
    return event;
}

pub fn deinit(self: *DeviceMotionEvent, page: *Page) void {
    self._proto.deinit(page);
}

pub fn releaseRef(self: *DeviceMotionEvent, page: *Page) void {
    self._proto._rc.release(self, page);
}

pub fn acquireRef(self: *DeviceMotionEvent) void {
    self._proto.acquireRef();
}

pub fn asEvent(self: *DeviceMotionEvent) *Event {
    return self._proto;
}

// There is no motion sensor, so the acceleration and rotation members are null.

pub fn getAcceleration(_: *const DeviceMotionEvent) ?bool {
    return null;
}

pub fn getRotationRate(_: *const DeviceMotionEvent) ?bool {
    return null;
}

pub fn getInterval(self: *const DeviceMotionEvent) f64 {
    return self._interval;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(DeviceMotionEvent);
    pub const Meta = struct {
        pub const name = "DeviceMotionEvent";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };
    pub const constructor = bridge.constructor(DeviceMotionEvent.init, .{});
    pub const acceleration = bridge.accessor(DeviceMotionEvent.getAcceleration, null, .{});
    pub const accelerationIncludingGravity = bridge.accessor(DeviceMotionEvent.getAcceleration, null, .{});
    pub const rotationRate = bridge.accessor(DeviceMotionEvent.getRotationRate, null, .{});
    pub const interval = bridge.accessor(DeviceMotionEvent.getInterval, null, .{});
};
