//! Text tracks of media elements: HTMLMediaElement.textTracks, addTextTrack()
//! and HTMLTrackElement.track.
//! https://html.spec.whatwg.org/multipage/media.html#text-track-api
//!
//! There is no media pipeline: track files are not fetched, and activeCues
//! reflects currentTime without cuechange events.

const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const EventTarget = @import("../event/EventTarget.zig");
const Media = @import("../element/html/Media.zig");
const Track = @import("../element/html/Track.zig");
const TextTrackCue = @import("TextTrackCue.zig");
const TrackEvent = @import("../event/TrackEvent.zig");
const Event = @import("../event/Event.zig");
const String = @import("../../../../support/string.zig").String;

const Allocator = std.mem.Allocator;

pub fn registerTypes() []const type {
    return &.{ TextTrack, TextTrackList, TextTrackList.Iterator, TextTrackCueList, TextTrackCueList.Iterator };
}

/// One queued `addtrack` or `change` event.
const ListTask = struct {
    list: *TextTrackList,
    arena: Allocator,
    track: ?*TextTrack,

    fn queue(list: *TextTrackList, track: ?*TextTrack) !void {
        const frame = list._frame;
        const arena = try frame.getArena(.tiny, "TextTrackList.task");
        errdefer frame.releaseArena(arena);
        const task = try arena.create(ListTask);
        task.* = .{ .list = list, .arena = arena, .track = track };
        try frame.js.scheduler.add(task, run, 0, .{ .name = "TextTrackList", .finalizer = finalize });
    }

    fn run(ctx: *anyopaque) !?u32 {
        const self: *ListTask = @ptrCast(@alignCast(ctx));
        const list = self.list;
        const frame = list._frame;
        defer frame.releaseArena(self.arena);

        const name: []const u8 = if (self.track == null) "change" else "addtrack";
        const handler = if (self.track == null) list._on_change else list._on_add_track;
        if (self.track == null) list._change_queued = false;
        if (!frame._event_manager.hasDirectListeners(list._proto, name, handler)) return null;

        var scope: js.Local.Scope = undefined;
        frame.js.localScope(&scope);
        defer scope.deinit();

        const event: *Event = if (self.track) |track|
            (try TrackEvent.initTrusted(comptime .wrap("addtrack"), track, frame)).asEvent()
        else
            try Event.initTrusted(comptime .wrap("change"), .{}, frame._page);
        try frame._event_manager.dispatchDirect(list._proto, event, handler, .{ .context = "TextTrackList" });
        return null;
    }

    fn finalize(ctx: *anyopaque) void {
        const self: *ListTask = @ptrCast(@alignCast(ctx));
        self.list._frame.releaseArena(self.arena);
    }
};

const Mode = enum { disabled, hidden, showing };

pub const TextTrack = struct {
    _proto: *EventTarget,
    _frame: *Frame,
    /// Set for tracks declared with <track>; their metadata stays live.
    _element: ?*Track = null,
    _media: ?*Media = null,
    _kind: []const u8 = "subtitles",
    _label: []const u8 = "",
    _language: []const u8 = "",
    _mode: Mode = .disabled,
    _cues: std.ArrayListUnmanaged(*TextTrackCue) = .empty,
    _cue_list: ?*TextTrackCueList = null,
    _active_list: ?*TextTrackCueList = null,
    _on_cue_change: ?js.Function.Global = null,

    fn create(frame: *Frame, template: TextTrack) !*TextTrack {
        return frame._factory.eventTarget(template);
    }

    /// HTMLTrackElement.track
    pub fn ofElement(element: *Track, frame: *Frame) !*TextTrack {
        if (element._track) |track| return track;
        const track = try create(frame, .{ ._proto = undefined, ._frame = frame, ._element = element });
        if (element.asElement().getAttributeSafe(comptime .wrap("default")) != null) track._mode = .showing;
        element._track = track;
        return track;
    }

    fn attribute(element: *Track, comptime name: []const u8) []const u8 {
        return element.asElement().getAttributeSafe(comptime .wrap(name)) orelse "";
    }

    pub fn getKind(self: *const TextTrack) []const u8 {
        const element = self._element orelse return self._kind;
        // The element's kind defaults to subtitles when the attribute is absent.
        if (element.asElement().getAttributeSafe(comptime .wrap("kind")) == null) return "subtitles";
        return element._kind.str();
    }
    pub fn getLabel(self: *const TextTrack) []const u8 {
        return if (self._element) |element| attribute(element, "label") else self._label;
    }
    pub fn getLanguage(self: *const TextTrack) []const u8 {
        return if (self._element) |element| attribute(element, "srclang") else self._language;
    }
    pub fn getId(self: *const TextTrack) []const u8 {
        return if (self._element) |element| attribute(element, "id") else "";
    }
    pub fn getInBandType(_: *const TextTrack) []const u8 {
        return "";
    }

    pub fn getMode(self: *const TextTrack) []const u8 {
        return @tagName(self._mode);
    }
    pub fn setMode(self: *TextTrack, value: []const u8) !void {
        // An unknown enumeration value is ignored.
        const mode = std.meta.stringToEnum(Mode, value) orelse return;
        if (mode == self._mode) return;
        self._mode = mode;
        const media = self._media orelse return;
        const list = media._text_tracks orelse return;
        if (list._change_queued) return;
        try ListTask.queue(list, null);
        list._change_queued = true;
    }

    fn cueList(self: *TextTrack, active: bool) !*TextTrackCueList {
        const slot = if (active) &self._active_list else &self._cue_list;
        if (slot.*) |existing| return existing;
        const list = try self._frame._factory.create(TextTrackCueList{ ._track = self, ._active = active });
        slot.* = list;
        return list;
    }

    pub fn getCues(self: *TextTrack) !?*TextTrackCueList {
        return if (self._mode == .disabled) null else try self.cueList(false);
    }
    pub fn getActiveCues(self: *TextTrack) !?*TextTrackCueList {
        return if (self._mode == .disabled) null else try self.cueList(true);
    }

    fn before(a: *const TextTrackCue, b: *const TextTrackCue) bool {
        if (a._start_time != b._start_time) return a._start_time < b._start_time;
        return a._end_time > b._end_time;
    }

    pub fn addCue(self: *TextTrack, cue: *TextTrackCue) !void {
        if (cue._track) |previous| previous.detach(cue);
        var index: usize = 0;
        while (index < self._cues.items.len and !before(cue, self._cues.items[index])) index += 1;
        try self._cues.insert(self._frame.arena, index, cue);
        cue._track = self;
    }

    fn detach(self: *TextTrack, cue: *TextTrackCue) void {
        const index = std.mem.indexOfScalar(*TextTrackCue, self._cues.items, cue) orelse return;
        _ = self._cues.orderedRemove(index);
        cue._track = null;
    }

    pub fn removeCue(self: *TextTrack, cue: *TextTrackCue) !void {
        if (cue._track != self) return error.NotFound;
        self.detach(cue);
    }

    pub fn getOnCueChange(self: *const TextTrack) ?js.Function.Global {
        return self._on_cue_change;
    }
    pub fn setOnCueChange(self: *TextTrack, callback: ?js.Function.Global) void {
        self._on_cue_change = callback;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(TextTrack);
        pub const Meta = struct {
            pub const name = "TextTrack";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const Prototype = EventTarget;
        pub const kind = bridge.accessor(TextTrack.getKind, null, .{});
        pub const label = bridge.accessor(TextTrack.getLabel, null, .{});
        pub const language = bridge.accessor(TextTrack.getLanguage, null, .{});
        pub const id = bridge.accessor(TextTrack.getId, null, .{});
        pub const inBandMetadataTrackDispatchType = bridge.accessor(TextTrack.getInBandType, null, .{});
        pub const mode = bridge.accessor(TextTrack.getMode, TextTrack.setMode, .{});
        pub const cues = bridge.accessor(TextTrack.getCues, null, .{});
        pub const activeCues = bridge.accessor(TextTrack.getActiveCues, null, .{});
        pub const addCue = bridge.function(TextTrack.addCue, .{ .dom_exception = true });
        pub const removeCue = bridge.function(TextTrack.removeCue, .{ .dom_exception = true });
        pub const oncuechange = bridge.accessor(TextTrack.getOnCueChange, TextTrack.setOnCueChange, .{});
    };
};

pub const TextTrackList = struct {
    _proto: *EventTarget,
    _frame: *Frame,
    _media: *Media,
    /// Tracks created by addTextTrack(), listed after the <track> ones.
    _added: std.ArrayListUnmanaged(*TextTrack) = .empty,
    _change_queued: bool = false,
    _on_change: ?js.Function.Global = null,
    _on_add_track: ?js.Function.Global = null,
    _on_remove_track: ?js.Function.Global = null,

    /// `media.textTracks`, one per element.
    pub fn of(media: *Media, frame: *Frame) !*TextTrackList {
        if (media._text_tracks) |list| return list;
        const owner = media.asNode().ownerFrame(frame);
        const list = try owner._factory.eventTarget(TextTrackList{ ._proto = undefined, ._frame = owner, ._media = media });
        media._text_tracks = list;
        return list;
    }

    pub fn add(self: *TextTrackList, kind: []const u8, label: []const u8, language: []const u8) !*TextTrack {
        const known = [_][]const u8{ "subtitles", "captions", "descriptions", "chapters", "metadata" };
        const valid = for (known) |name| {
            if (std.mem.eql(u8, kind, name)) break name;
        } else return error.TypeError;

        const frame = self._frame;
        const track = try TextTrack.create(frame, .{
            ._proto = undefined,
            ._frame = frame,
            ._media = self._media,
            ._kind = valid,
            ._label = try frame.dupeString(label),
            ._language = try frame.dupeString(language),
            ._mode = .hidden,
        });
        try self._added.append(frame.arena, track);
        try ListTask.queue(self, track);
        return track;
    }

    fn items(self: *TextTrackList) ![]const *TextTrack {
        const frame = self._frame;
        var result: std.ArrayList(*TextTrack) = .empty;
        var child = self._media.asNode().firstChild();
        while (child) |node| : (child = node.nextSibling()) {
            const element = node.is(Track) orelse continue;
            const track = try TextTrack.ofElement(element, frame);
            track._media = self._media;
            try result.append(frame.call_arena, track);
        }
        try result.appendSlice(frame.call_arena, self._added.items);
        return result.items;
    }

    pub fn getLength(self: *TextTrackList) !u32 {
        return @intCast((try self.items()).len);
    }

    pub fn getTrackById(self: *TextTrackList, id: []const u8) !?*TextTrack {
        for (try self.items()) |track| {
            if (std.mem.eql(u8, track.getId(), id)) return track;
        }
        return null;
    }

    fn indexedGet(self: *TextTrackList, index: usize, _: *Frame) !*TextTrack {
        const list = try self.items();
        if (index >= list.len) return error.NotHandled;
        return list[index];
    }

    fn getIndexes(self: *TextTrackList, frame: *Frame) !js.Array {
        const count = try self.getLength();
        var array = frame.js.local.?.newArray(count);
        for (0..count) |i| {
            _ = try array.set(@intCast(i), i, .{});
        }
        return array;
    }

    pub fn iterator(self: *TextTrackList, exec: *const js.Execution) !*Iterator {
        return Iterator.init(.{ .list = try self.items() }, exec);
    }

    pub const Iterator = @import("../collections/iterator.zig").Entry(struct {
        list: []const *TextTrack,
        index: usize = 0,

        pub fn next(self: *@This(), _: *const js.Execution) ?*TextTrack {
            if (self.index >= self.list.len) return null;
            defer self.index += 1;
            return self.list[self.index];
        }
    }, null);

    pub fn getOnChange(self: *const TextTrackList) ?js.Function.Global {
        return self._on_change;
    }
    pub fn setOnChange(self: *TextTrackList, callback: ?js.Function.Global) void {
        self._on_change = callback;
    }
    pub fn getOnAddTrack(self: *const TextTrackList) ?js.Function.Global {
        return self._on_add_track;
    }
    pub fn setOnAddTrack(self: *TextTrackList, callback: ?js.Function.Global) void {
        self._on_add_track = callback;
    }
    pub fn getOnRemoveTrack(self: *const TextTrackList) ?js.Function.Global {
        return self._on_remove_track;
    }
    pub fn setOnRemoveTrack(self: *TextTrackList, callback: ?js.Function.Global) void {
        self._on_remove_track = callback;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(TextTrackList);
        pub const Meta = struct {
            pub const name = "TextTrackList";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const Prototype = EventTarget;
        pub const length = bridge.accessor(TextTrackList.getLength, null, .{});
        pub const getTrackById = bridge.function(TextTrackList.getTrackById, .{});
        pub const onchange = bridge.accessor(TextTrackList.getOnChange, TextTrackList.setOnChange, .{});
        pub const onaddtrack = bridge.accessor(TextTrackList.getOnAddTrack, TextTrackList.setOnAddTrack, .{});
        pub const onremovetrack = bridge.accessor(TextTrackList.getOnRemoveTrack, TextTrackList.setOnRemoveTrack, .{});
        pub const @"[]" = bridge.indexed(TextTrackList.indexedGet, TextTrackList.getIndexes, .{ .null_as_undefined = true });
        pub const symbol_iterator = bridge.iterator(TextTrackList.iterator, .{});
    };
};

/// A live view of one track's cues, all of them or only the active ones.
pub const TextTrackCueList = struct {
    _track: *TextTrack,
    _active: bool,

    fn items(self: *const TextTrackCueList) ![]const *TextTrackCue {
        const track = self._track;
        if (!self._active) return track._cues.items;
        const media = track._media orelse return &.{};
        const now = media.getCurrentTime();
        var result: std.ArrayList(*TextTrackCue) = .empty;
        for (track._cues.items) |cue| {
            if (cue._start_time <= now and now < cue._end_time) try result.append(track._frame.call_arena, cue);
        }
        return result.items;
    }

    pub fn getLength(self: *const TextTrackCueList) !u32 {
        return @intCast((try self.items()).len);
    }

    pub fn getCueById(self: *const TextTrackCueList, id: []const u8) !?*TextTrackCue {
        if (id.len == 0) return null;
        for (try self.items()) |cue| {
            if (std.mem.eql(u8, cue._id, id)) return cue;
        }
        return null;
    }

    fn indexedGet(self: *TextTrackCueList, index: usize, _: *Frame) !*TextTrackCue {
        const list = try self.items();
        if (index >= list.len) return error.NotHandled;
        return list[index];
    }

    fn getIndexes(self: *TextTrackCueList, frame: *Frame) !js.Array {
        const count = try self.getLength();
        var array = frame.js.local.?.newArray(count);
        for (0..count) |i| {
            _ = try array.set(@intCast(i), i, .{});
        }
        return array;
    }

    pub fn iterator(self: *TextTrackCueList, exec: *const js.Execution) !*Iterator {
        // Script may add or remove cues while iterating.
        const snapshot = try self._track._frame.arena.dupe(*TextTrackCue, try self.items());
        return Iterator.init(.{ .list = snapshot }, exec);
    }

    pub const Iterator = @import("../collections/iterator.zig").Entry(struct {
        list: []const *TextTrackCue,
        index: usize = 0,

        pub fn next(self: *@This(), _: *const js.Execution) ?*TextTrackCue {
            if (self.index >= self.list.len) return null;
            defer self.index += 1;
            return self.list[self.index];
        }
    }, null);

    pub const JsApi = struct {
        pub const bridge = js.Bridge(TextTrackCueList);
        pub const Meta = struct {
            pub const name = "TextTrackCueList";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const length = bridge.accessor(TextTrackCueList.getLength, null, .{});
        pub const getCueById = bridge.function(TextTrackCueList.getCueById, .{});
        pub const @"[]" = bridge.indexed(TextTrackCueList.indexedGet, TextTrackCueList.getIndexes, .{ .null_as_undefined = true });
        pub const symbol_iterator = bridge.iterator(TextTrackCueList.iterator, .{});
    };
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: text tracks and media session" {
    try testing.htmlRunner("media/text_tracks.html", .{});
}
