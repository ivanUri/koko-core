const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const String = @import("../../../../support/string.zig").String;
const Event = @import("Event.zig");
const TextTrack = @import("../media/text_tracks.zig").TextTrack;

const Allocator = @import("std").mem.Allocator;

const TrackEvent = @This();

_proto: *Event,
_track: ?*TextTrack,

const Options = Event.inheritOptions(TrackEvent, struct {
    track: ?*TextTrack = null,
});

pub fn init(typ: []const u8, opts_: ?Options, frame: *Frame) !*TrackEvent {
    const arena = try frame.getArena(.tiny, "TrackEvent");
    errdefer frame.releaseArena(arena);
    return create(arena, try String.init(arena, typ, .{}), opts_ orelse Options{}, false, frame);
}

pub fn initTrusted(typ: String, track: *TextTrack, frame: *Frame) !*TrackEvent {
    const arena = try frame.getArena(.tiny, "TrackEvent.trusted");
    errdefer frame.releaseArena(arena);
    return create(arena, typ, .{ .track = track }, true, frame);
}

fn create(arena: Allocator, typ: String, opts: Options, trusted: bool, frame: *Frame) !*TrackEvent {
    const event = try frame._factory.event(arena, typ, TrackEvent{ ._proto = undefined, ._track = opts.track });
    Event.populatePrototypes(event, opts, trusted);
    return event;
}

pub fn asEvent(self: *TrackEvent) *Event {
    return self._proto;
}

pub fn getTrack(self: *const TrackEvent) ?*TextTrack {
    return self._track;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(TrackEvent);
    pub const Meta = struct {
        pub const name = "TrackEvent";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };
    pub const constructor = bridge.constructor(TrackEvent.init, .{});
    pub const track = bridge.accessor(TrackEvent.getTrack, null, .{});
};
