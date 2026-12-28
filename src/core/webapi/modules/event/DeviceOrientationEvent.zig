// Behaviour ported from Lightpanda (https://github.com/lightpanda-io/browser),
// Copyright (C) 2023-2026 Lightpanda (Selecy SAS), AGPL-3.0.
// https://w3c.github.io/deviceorientation/#deviceorientation
const js = @import("../../../js/js.zig");
const Page = @import("../../../browser/Page.zig");
const Event = @import("Event.zig");
const String = @import("../../../../support/string.zig").String;

const DeviceOrientationEvent = @This();

_proto: *Event,
_alpha: ?f64 = null,
_beta: ?f64 = null,
_gamma: ?f64 = null,
_absolute: bool = false,

const Options = Event.inheritOptions(DeviceOrientationEvent, struct {
    alpha: ?f64 = null,
    beta: ?f64 = null,
    gamma: ?f64 = null,
    absolute: bool = false,
});

pub fn init(typ: []const u8, opts_: ?Options, page: *Page) !*DeviceOrientationEvent {
    const arena = try page.getArena(.tiny, "DeviceOrientationEvent");
    errdefer page.releaseArena(arena);
    const opts = opts_ orelse Options{};
    const type_string = try String.init(arena, typ, .{});
    const event = try page.factory.event(arena, type_string, DeviceOrientationEvent{
        ._proto = undefined,
        ._alpha = opts.alpha,
        ._beta = opts.beta,
        ._gamma = opts.gamma,
        ._absolute = opts.absolute,
    });
    Event.populatePrototypes(event, opts, false);
    return event;
}

pub fn deinit(self: *DeviceOrientationEvent, page: *Page) void {
    self._proto.deinit(page);
}

pub fn releaseRef(self: *DeviceOrientationEvent, page: *Page) void {
    self._proto._rc.release(self, page);
}

pub fn acquireRef(self: *DeviceOrientationEvent) void {
    self._proto.acquireRef();
}

pub fn asEvent(self: *DeviceOrientationEvent) *Event {
    return self._proto;
}

pub fn getAlpha(self: *const DeviceOrientationEvent) ?f64 {
    return self._alpha;
}

pub fn getBeta(self: *const DeviceOrientationEvent) ?f64 {
    return self._beta;
}

pub fn getGamma(self: *const DeviceOrientationEvent) ?f64 {
    return self._gamma;
}

pub fn getAbsolute(self: *const DeviceOrientationEvent) bool {
    return self._absolute;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(DeviceOrientationEvent);
    pub const Meta = struct {
        pub const name = "DeviceOrientationEvent";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };
    pub const constructor = bridge.constructor(DeviceOrientationEvent.init, .{});
    pub const alpha = bridge.accessor(DeviceOrientationEvent.getAlpha, null, .{});
    pub const beta = bridge.accessor(DeviceOrientationEvent.getBeta, null, .{});
    pub const gamma = bridge.accessor(DeviceOrientationEvent.getGamma, null, .{});
    pub const absolute = bridge.accessor(DeviceOrientationEvent.getAbsolute, null, .{});
};
