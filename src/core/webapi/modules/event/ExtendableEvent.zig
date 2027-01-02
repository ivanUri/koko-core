// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.

const js = @import("../../../js/js.zig");
const Page = @import("../../../browser/Page.zig");
const Event = @import("Event.zig");
const String = @import("../../../../support/string.zig").String;
const ServiceWorkerRuntime = @import("../workers/service_worker.zig").ServiceWorkerRuntime;

const ExtendableEvent = @This();

_proto: *Event,
/// Set only on the lifecycle events the browser itself dispatches.
_runtime: ?*ServiceWorkerRuntime = null,

const Options = Event.inheritOptions(ExtendableEvent, struct {});

pub fn init(typ: []const u8, opts_: ?Options, page: *Page) !*ExtendableEvent {
    const arena = try page.getArena(.small, "ExtendableEvent");
    errdefer page.releaseArena(arena);
    const type_string = try String.init(arena, typ, .{});
    const event = try page.factory.event(arena, type_string, ExtendableEvent{ ._proto = undefined });
    Event.populatePrototypes(event, opts_ orelse Options{}, false);
    return event;
}

pub fn initTrusted(typ: String, page: *Page) !*ExtendableEvent {
    const arena = try page.getArena(.small, "ExtendableEvent.trusted");
    errdefer page.releaseArena(arena);
    const event = try page.factory.event(arena, typ, ExtendableEvent{ ._proto = undefined });
    Event.populatePrototypes(event, Options{}, true);
    return event;
}

pub fn asEvent(self: *ExtendableEvent) *Event {
    return self._proto;
}

/// Script-constructed events are never active, so they throw as specified.
pub fn waitUntil(self: *ExtendableEvent, value: js.Value, exec: *js.Execution) !void {
    const runtime = self._runtime orelse return error.InvalidStateError;
    const local = exec.context.local orelse return error.NotHandled;
    try runtime.extendLifetime(value, local);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(ExtendableEvent);

    pub const Meta = struct {
        pub const name = "ExtendableEvent";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(ExtendableEvent.init, .{});
    pub const waitUntil = bridge.function(ExtendableEvent.waitUntil, .{ .dom_exception = true });
};
