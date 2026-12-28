// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public License
// along with this program.  If not, see <https://www.gnu.org/licenses/>.

const std = @import("std");
const js = @import("../../../../js/js.zig");
const String = @import("../../../../../support/string.zig").String;
const Frame = @import("../../../../browser/Frame.zig");

const Node = @import("../../dom/Node.zig");
const Element = @import("../../dom/Element.zig");
const HtmlElement = @import("../Html.zig");
const Event = @import("../../event/Event.zig");
pub const Audio = @import("Audio.zig");
pub const Video = @import("Video.zig");
const MediaError = @import("../../media/MediaError.zig");
const text_tracks = @import("../../media/text_tracks.zig");
const playback = @import("../../media/playback.zig");
const Reflection = @import("AttributeReflection.zig");

const Media = @This();
pub const _webapi_html_element = true;

fn baseWebApiType(comptime T: type) type {
    return switch (@typeInfo(T)) {
        .pointer => |pointer| pointer.child,
        else => T,
    };
}

fn webApiName(comptime T: type) ?[]const u8 {
    const Base = baseWebApiType(T);
    if (!@hasDecl(Base, "JsApi")) return null;
    const Api = Base.JsApi;
    if (!@hasDecl(Api, "Meta")) return null;
    const Meta = Api.Meta;
    if (!@hasDecl(Meta, "name")) return null;
    return Meta.name;
}

/// A time range list is returned by HTMLMediaElement.buffered, played and
/// seekable. Koko currently has no decoder-backed ranges, so these lists are
/// empty, but they still need to be real Web API objects rather than undefined.
pub const TimeRanges = struct {
    _length: u32 = 0,

    pub fn getLength(self: *const TimeRanges) u32 {
        return self._length;
    }

    pub fn start(self: *const TimeRanges, index: u32) !f64 {
        if (index >= self._length) return error.IndexSizeError;
        return 0;
    }

    pub fn end(self: *const TimeRanges, index: u32) !f64 {
        if (index >= self._length) return error.IndexSizeError;
        return 0;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(TimeRanges);
        pub const Meta = struct {
            pub const name = "TimeRanges";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };

        pub const length = bridge.accessor(TimeRanges.getLength, null, .{});
        pub const start = bridge.function(TimeRanges.start, .{ .dom_exception = true });
        pub const end = bridge.function(TimeRanges.end, .{ .dom_exception = true });
    };
};

pub const ReadyState = enum(u16) {
    HAVE_NOTHING = 0,
    HAVE_METADATA = 1,
    HAVE_CURRENT_DATA = 2,
    HAVE_FUTURE_DATA = 3,
    HAVE_ENOUGH_DATA = 4,
};

pub const NetworkState = enum(u16) {
    NETWORK_EMPTY = 0,
    NETWORK_IDLE = 1,
    NETWORK_LOADING = 2,
    NETWORK_NO_SOURCE = 3,
};

pub const Type = union(enum) {
    generic,
    audio: *Audio,
    video: *Video,
};

_type: Type,
_proto: *HtmlElement,
_paused: bool = true,
_current_time: f64 = 0,
_volume: f64 = 1.0,
_muted: bool = false,
_preserves_pitch: bool = true,
_playback_rate: f64 = 1.0,
_ready_state: ReadyState = .HAVE_NOTHING,
_network_state: NetworkState = .NETWORK_EMPTY,
_error: ?*MediaError = null,
_text_tracks: ?*text_tracks.TextTrackList = null,
_remote: ?*playback.RemotePlayback = null,
_default_playback_rate: f64 = 1.0,
_sink_id: []const u8 = "",

pub fn getTextTracks(self: *Media, frame: *Frame) !*text_tracks.TextTrackList {
    return text_tracks.TextTrackList.of(self, frame);
}

pub fn addTextTrack(self: *Media, kind: []const u8, label: ?[]const u8, language: ?[]const u8, frame: *Frame) !*text_tracks.TextTrack {
    const list = try text_tracks.TextTrackList.of(self, frame);
    return list.add(kind, label orelse "", language orelse "");
}

pub fn getRemote(self: *Media, frame: *Frame) !*playback.RemotePlayback {
    if (self._remote) |remote| return remote;
    const owner = self.asNode().ownerFrame(frame);
    const remote = try owner._factory.eventTarget(playback.RemotePlayback{ ._proto = undefined });
    self._remote = remote;
    return remote;
}

pub fn getDefaultPlaybackRate(self: *const Media) f64 {
    return self._default_playback_rate;
}
pub fn setDefaultPlaybackRate(self: *Media, value: f64) void {
    self._default_playback_rate = value;
}

pub fn getSinkId(self: *const Media) []const u8 {
    return self._sink_id;
}
pub fn setSinkId(self: *Media, sink_id: []const u8, frame: *Frame) !js.Promise {
    self._sink_id = try frame.dupeString(sink_id);
    return frame.js.local.?.resolvePromise(js.Undefined{});
}

pub fn asElement(self: *Media) *Element {
    return self._proto._proto;
}
pub fn asConstElement(self: *const Media) *const Element {
    return self._proto._proto;
}
pub fn asNode(self: *Media) *Node {
    return self.asElement().asNode();
}

pub fn is(self: *Media, comptime T: type) ?*T {
    switch (self._type) {
        .audio => |a| {
            if (T == *Audio) return a;
            if (comptime if (webApiName(T)) |name| std.mem.eql(u8, name, "HTMLAudioElement") else false) {
                return a;
            }
        },
        .video => |v| {
            if (T == *Video) return v;
            if (comptime if (webApiName(T)) |name| std.mem.eql(u8, name, "HTMLVideoElement") else false) {
                return v;
            }
        },
        .generic => {},
    }
    return null;
}

pub fn as(self: *Media, comptime T: type) *T {
    return self.is(T).?;
}

const MediaKind = enum { audio, video, generic };

pub fn canPlayType(self: *const Media, mime_type: []const u8, frame: *Frame) []const u8 {
    const pos = std.mem.indexOfScalar(u8, mime_type, ';') orelse mime_type.len;
    const base_type = std.mem.trim(u8, mime_type[0..pos], &std.ascii.whitespace);

    if (base_type.len > frame.buf.len) {
        return "";
    }
    const lower = std.ascii.lowerString(&frame.buf, base_type);
    const media_kind: MediaKind = switch (self._type) {
        .audio => .audio,
        .video => .video,
        .generic => .generic,
    };

    if (isProbablySupported(lower, media_kind)) {
        return "probably";
    }
    if (isMaybeSupported(lower, media_kind)) {
        return "maybe";
    }
    return "";
}

fn isProbablySupported(mime_type: []const u8, _: MediaKind) bool {
    if (std.mem.eql(u8, mime_type, "video/mp4")) return true;
    if (std.mem.eql(u8, mime_type, "video/webm")) return true;
    if (std.mem.eql(u8, mime_type, "audio/mp4")) return true;
    if (std.mem.eql(u8, mime_type, "audio/webm")) return true;
    if (std.mem.eql(u8, mime_type, "audio/mpeg")) return true;
    if (std.mem.eql(u8, mime_type, "audio/mp3")) return true;
    // CreepJS probes every mime on both <audio> and <video>; Chrome answers the same on both.
    if (std.mem.eql(u8, mime_type, "audio/ogg")) return true;
    if (std.mem.eql(u8, mime_type, "audio/wav")) return true;
    if (std.mem.eql(u8, mime_type, "audio/wave")) return true;
    if (std.mem.eql(u8, mime_type, "audio/x-wav")) return true;
    if (std.mem.eql(u8, mime_type, "audio/aac")) return true;
    return false;
}

fn isMaybeSupported(mime_type: []const u8, media_kind: MediaKind) bool {
    _ = media_kind;
    if (std.mem.eql(u8, mime_type, "audio/mpegurl")) return true;
    if (std.mem.eql(u8, mime_type, "audio/x-m4a")) return true;
    if (std.mem.eql(u8, mime_type, "video/x-matroska")) return true;
    if (std.mem.eql(u8, mime_type, "video/x-m4v")) return true;
    if (std.mem.eql(u8, mime_type, "audio/flac")) return true;
    return false;
}

pub fn play(self: *Media, frame: *Frame) !js.Promise {
    const was_paused = self._paused;
    self._paused = false;
    self._ready_state = .HAVE_ENOUGH_DATA;
    self._network_state = .NETWORK_IDLE;
    if (was_paused) {
        try self.dispatchEvent("play", frame);
        try self.dispatchEvent("playing", frame);
    }
    return frame.js.local.?.resolvePromise(js.Undefined{});
}

pub fn pause(self: *Media, frame: *Frame) !void {
    if (!self._paused) {
        self._paused = true;
        try self.dispatchEvent("pause", frame);
    }
}

pub fn load(self: *Media, frame: *Frame) !void {
    self._paused = true;
    self._current_time = 0;
    self._ready_state = .HAVE_NOTHING;
    self._network_state = .NETWORK_LOADING;
    self._error = null;
    try self.dispatchEvent("emptied", frame);
}

fn dispatchEvent(self: *Media, comptime name: []const u8, frame: *Frame) !void {
    // Media events are generated by the user agent. The dispatch pipeline owns
    // their only transient reference and releases their arena after dispatch.
    const event = try Event.initTrusted(comptime .wrap(name), .{ .bubbles = false, .cancelable = false }, frame._page);
    try frame._event_manager.dispatch(self.asElement().asEventTarget(), event);
}

pub fn getPaused(self: *const Media) bool {
    return self._paused;
}

pub fn getCurrentTime(self: *const Media) f64 {
    return self._current_time;
}

pub fn getDuration(_: *const Media) f64 {
    return std.math.nan(f64);
}

fn emptyTimeRanges(frame: *Frame) !*TimeRanges {
    return frame._factory.create(TimeRanges{});
}

pub fn getBuffered(_: *const Media, frame: *Frame) !*TimeRanges {
    return emptyTimeRanges(frame);
}

pub fn getPlayed(_: *const Media, frame: *Frame) !*TimeRanges {
    return emptyTimeRanges(frame);
}

pub fn getSeekable(_: *const Media, frame: *Frame) !*TimeRanges {
    return emptyTimeRanges(frame);
}

pub fn getReadyState(self: *const Media) u16 {
    return @backingInt(self._ready_state);
}

pub fn getNetworkState(self: *const Media) u16 {
    return @backingInt(self._network_state);
}

pub fn getEnded(_: *const Media) bool {
    return false;
}

pub fn getSeeking(_: *const Media) bool {
    return false;
}

pub fn getError(self: *const Media) ?*MediaError {
    return self._error;
}

pub fn getVolume(self: *const Media) f64 {
    return self._volume;
}

pub fn setVolume(self: *Media, value: f64) void {
    self._volume = @max(0.0, @min(1.0, value));
}

pub fn getMuted(self: *const Media) bool {
    return self._muted;
}

pub fn setMuted(self: *Media, value: bool) void {
    self._muted = value;
}

pub fn getPlaybackRate(self: *const Media) f64 {
    return self._playback_rate;
}

pub fn setPlaybackRate(self: *Media, value: f64) void {
    self._playback_rate = value;
}

pub fn setCurrentTime(self: *Media, value: f64) void {
    self._current_time = value;
}

pub fn getSrc(self: *const Media, frame: *Frame) ![]const u8 {
    const element = self.asConstElement();
    const src = element.getAttributeSafe(comptime .wrap("src")) orelse return "";
    if (src.len == 0) {
        return "";
    }
    return element.asConstNode().resolveURL(src, frame, .{});
}

pub fn setSrc(self: *Media, value: []const u8, frame: *Frame) !void {
    try self.asElement().setAttributeSafe(comptime .wrap("src"), .wrap(value), frame);
}

pub fn getAutoplay(self: *const Media) bool {
    return self.asConstElement().getAttributeSafe(comptime .wrap("autoplay")) != null;
}

pub fn setAutoplay(self: *Media, value: bool, frame: *Frame) !void {
    if (value) {
        try self.asElement().setAttributeSafe(comptime .wrap("autoplay"), .wrap(""), frame);
    } else {
        try self.asElement().removeAttribute(comptime .wrap("autoplay"), frame);
    }
}

pub fn getControls(self: *const Media) bool {
    return self.asConstElement().getAttributeSafe(comptime .wrap("controls")) != null;
}

pub fn setControls(self: *Media, value: bool, frame: *Frame) !void {
    if (value) {
        try self.asElement().setAttributeSafe(comptime .wrap("controls"), .wrap(""), frame);
    } else {
        try self.asElement().removeAttribute(comptime .wrap("controls"), frame);
    }
}

pub fn getLoop(self: *const Media) bool {
    return self.asConstElement().getAttributeSafe(comptime .wrap("loop")) != null;
}

pub fn setLoop(self: *Media, value: bool, frame: *Frame) !void {
    if (value) {
        try self.asElement().setAttributeSafe(comptime .wrap("loop"), .wrap(""), frame);
    } else {
        try self.asElement().removeAttribute(comptime .wrap("loop"), frame);
    }
}

pub fn getPreload(self: *const Media) []const u8 {
    return self.asConstElement().getAttributeSafe(comptime .wrap("preload")) orelse "auto";
}

pub fn setPreload(self: *Media, value: []const u8, frame: *Frame) !void {
    try self.asElement().setAttributeSafe(comptime .wrap("preload"), .wrap(value), frame);
}

// IDL declares these setters as restricted double, not unrestricted double.
// Keep native setter signatures intact for internal callers.
fn setVolumeWebIDL(self: *Media, value: js.WebIDLFloat.Double) void {
    self.setVolume(value.value);
}

fn setPlaybackRateWebIDL(self: *Media, value: js.WebIDLFloat.Double) void {
    self.setPlaybackRate(value.value);
}

fn setCurrentTimeWebIDL(self: *Media, value: js.WebIDLFloat.Double) void {
    self.setCurrentTime(value.value);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Media);

    pub const Meta = struct {
        pub const name = "HTMLMediaElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const NETWORK_EMPTY = bridge.property(@backingInt(NetworkState.NETWORK_EMPTY), .{ .template = true });
    pub const NETWORK_IDLE = bridge.property(@backingInt(NetworkState.NETWORK_IDLE), .{ .template = true });
    pub const NETWORK_LOADING = bridge.property(@backingInt(NetworkState.NETWORK_LOADING), .{ .template = true });
    pub const NETWORK_NO_SOURCE = bridge.property(@backingInt(NetworkState.NETWORK_NO_SOURCE), .{ .template = true });

    pub const HAVE_NOTHING = bridge.property(@backingInt(ReadyState.HAVE_NOTHING), .{ .template = true });
    pub const HAVE_METADATA = bridge.property(@backingInt(ReadyState.HAVE_METADATA), .{ .template = true });
    pub const HAVE_CURRENT_DATA = bridge.property(@backingInt(ReadyState.HAVE_CURRENT_DATA), .{ .template = true });
    pub const HAVE_FUTURE_DATA = bridge.property(@backingInt(ReadyState.HAVE_FUTURE_DATA), .{ .template = true });
    pub const HAVE_ENOUGH_DATA = bridge.property(@backingInt(ReadyState.HAVE_ENOUGH_DATA), .{ .template = true });

    pub const src = bridge.accessor(Media.getSrc, Media.setSrc, .{});
    pub const currentSrc = bridge.accessor(Media.getSrc, null, .{});
    pub const crossOrigin = bridge.accessor(getCrossOrigin, setCrossOrigin, .{});
    fn getCrossOrigin(self: *Media) ?[]const u8 {
        const value = self.asElement().getAttributeSafe(comptime .wrap("crossorigin")) orelse return null;
        return if (std.ascii.eqlIgnoreCase(value, "use-credentials")) "use-credentials" else "anonymous";
    }
    fn setCrossOrigin(self: *Media, value: ?[]const u8, frame: *Frame) !void {
        const name: String = comptime .wrap("crossorigin");
        if (value) |v| return self.asElement().setAttributeSafe(name, .wrap(v), frame);
        try self.asElement().removeAttribute(name, frame);
    }
    pub const defaultMuted = bridge.accessor(getDefaultMuted, setDefaultMuted, .{});
    fn getDefaultMuted(self: *Media) bool {
        return self.asElement().getAttributeSafe(comptime .wrap("muted")) != null;
    }
    fn setDefaultMuted(self: *Media, value: bool, frame: *Frame) !void {
        const name: String = comptime .wrap("muted");
        if (value) return self.asElement().setAttributeSafe(name, .wrap(""), frame);
        try self.asElement().removeAttribute(name, frame);
    }
    pub const preservesPitch = bridge.accessor(getPreservesPitch, setPreservesPitch, .{});
    fn getPreservesPitch(self: *const Media) bool {
        return self._preserves_pitch;
    }
    fn setPreservesPitch(self: *Media, value: bool) void {
        self._preserves_pitch = value;
    }
    pub const autoplay = bridge.accessor(Media.getAutoplay, Media.setAutoplay, .{});
    pub const controls = bridge.accessor(Media.getControls, Media.setControls, .{});
    pub const loop = bridge.accessor(Media.getLoop, Media.setLoop, .{});
    pub const muted = bridge.accessor(Media.getMuted, Media.setMuted, .{});
    pub const preload = bridge.accessor(Media.getPreload, Media.setPreload, .{});
    pub const volume = bridge.accessor(Media.getVolume, Media.setVolumeWebIDL, .{});
    pub const playbackRate = bridge.accessor(Media.getPlaybackRate, Media.setPlaybackRateWebIDL, .{});
    pub const currentTime = bridge.accessor(Media.getCurrentTime, Media.setCurrentTimeWebIDL, .{});
    pub const duration = bridge.accessor(Media.getDuration, null, .{});
    pub const buffered = bridge.accessor(Media.getBuffered, null, .{});
    pub const played = bridge.accessor(Media.getPlayed, null, .{});
    pub const seekable = bridge.accessor(Media.getSeekable, null, .{});
    pub const paused = bridge.accessor(Media.getPaused, null, .{});
    pub const ended = bridge.accessor(Media.getEnded, null, .{});
    pub const seeking = bridge.accessor(Media.getSeeking, null, .{});
    pub const readyState = bridge.accessor(Media.getReadyState, null, .{});
    pub const networkState = bridge.accessor(Media.getNetworkState, null, .{});
    pub const @"error" = bridge.accessor(Media.getError, null, .{});

    pub const textTracks = bridge.accessor(Media.getTextTracks, null, .{});
    pub const addTextTrack = bridge.function(Media.addTextTrack, .{});
    pub const remote = bridge.accessor(Media.getRemote, null, .{});
    pub const disableRemotePlayback = bridge.accessor(Reflection.Boolean(Media, "disableremoteplayback").get, Reflection.Boolean(Media, "disableremoteplayback").set, .{});
    pub const defaultPlaybackRate = bridge.accessor(Media.getDefaultPlaybackRate, Media.setDefaultPlaybackRate, .{});
    pub const sinkId = bridge.accessor(Media.getSinkId, null, .{});
    pub const setSinkId = bridge.function(Media.setSinkId, .{});
    pub const canPlayType = bridge.function(Media.canPlayType, .{});
    pub const play = bridge.function(Media.play, .{});
    pub const pause = bridge.function(Media.pause, .{});
    pub const load = bridge.function(Media.load, .{});
};

const testing = @import("../../../../../testing/testing.zig");
test "WebApi: Media" {
    try testing.htmlRunner("element/html/media.html", .{});
}

test "WebApi: media WebIDL floating-point conversion" {
    try testing.htmlRunner("regression/webidl_float_conversion.html", .{});
}

test "WebApi: Media time range surfaces" {
    try testing.htmlRunner("regression/media_time_ranges.html", .{});
}
