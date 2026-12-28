// Behaviour ported from Lightpanda (https://github.com/lightpanda-io/browser),
// Copyright (C) 2023-2026 Lightpanda (Selecy SAS), AGPL-3.0.
// https://html.spec.whatwg.org/multipage/nav-history-apis.html#the-beforeunloadevent-interface
const js = @import("../../../js/js.zig");
const Page = @import("../../../browser/Page.zig");
const Event = @import("Event.zig");
const String = @import("../../../../support/string.zig").String;

const BeforeUnloadEvent = @This();

_proto: *Event,
_return_value: []const u8 = "",

const Options = Event.inheritOptions(BeforeUnloadEvent, struct {});

pub fn init(typ: []const u8, opts_: ?Options, page: *Page) !*BeforeUnloadEvent {
    const arena = try page.getArena(.tiny, "BeforeUnloadEvent");
    errdefer page.releaseArena(arena);
    const opts = opts_ orelse Options{};
    const type_string = try String.init(arena, typ, .{});
    const event = try page.factory.event(arena, type_string, BeforeUnloadEvent{
        ._proto = undefined,
    });
    Event.populatePrototypes(event, opts, false);
    return event;
}

pub fn deinit(self: *BeforeUnloadEvent, page: *Page) void {
    self._proto.deinit(page);
}

pub fn releaseRef(self: *BeforeUnloadEvent, page: *Page) void {
    self._proto._rc.release(self, page);
}

pub fn acquireRef(self: *BeforeUnloadEvent) void {
    self._proto.acquireRef();
}

pub fn asEvent(self: *BeforeUnloadEvent) *Event {
    return self._proto;
}

pub fn getReturnValue(self: *const BeforeUnloadEvent) []const u8 {
    return self._return_value;
}

pub fn setReturnValue(self: *BeforeUnloadEvent, value: []const u8) !void {
    self._return_value = try self._proto._arena.dupe(u8, value);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(BeforeUnloadEvent);
    pub const Meta = struct {
        pub const name = "BeforeUnloadEvent";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };
    // Per spec BeforeUnloadEvent has no constructor.
    pub const returnValue = bridge.accessor(BeforeUnloadEvent.getReturnValue, BeforeUnloadEvent.setReturnValue, .{});
};
