//! Media Session API: navigator.mediaSession and MediaMetadata.
//! https://w3c.github.io/mediasession/
//!
//! There is no platform media UI, so handlers are stored but never invoked.

const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const URL = @import("../../../browser/URL.zig");

pub fn registerTypes() []const type {
    return &.{ MediaSession, MediaMetadata };
}

const Action = enum {
    play,
    pause,
    seekbackward,
    seekforward,
    previoustrack,
    nexttrack,
    skipad,
    stop,
    seekto,
    togglemicrophone,
    togglecamera,
    hangup,
    previousslide,
    nextslide,
    enterpictureinpicture,
    voiceactivity,
};

pub const MediaSession = struct {
    _metadata: ?*MediaMetadata = null,
    _playback_state: []const u8 = "none",
    _handlers: [@typeInfo(Action).@"enum".field_names.len]?js.Function.Global = @splat(null),

    const PositionState = struct {
        duration: ?f64 = null,
        playbackRate: ?f64 = null,
        position: ?f64 = null,
    };

    pub fn getMetadata(self: *const MediaSession) ?*MediaMetadata {
        return self._metadata;
    }
    pub fn setMetadata(self: *MediaSession, metadata: ?*MediaMetadata) void {
        self._metadata = metadata;
    }
    pub fn getPlaybackState(self: *const MediaSession) []const u8 {
        return self._playback_state;
    }
    pub fn setPlaybackState(self: *MediaSession, value: []const u8) void {
        for ([_][]const u8{ "none", "paused", "playing" }) |known| {
            if (std.mem.eql(u8, value, known)) self._playback_state = known;
        }
    }

    pub fn setActionHandler(self: *MediaSession, name: []const u8, handler: ?js.Function.Global) !void {
        const action = std.meta.stringToEnum(Action, name) orelse return error.TypeError;
        self._handlers[@backingInt(action)] = handler;
    }

    pub fn setPositionState(_: *MediaSession, state_: ?PositionState) !void {
        const state = state_ orelse return;
        if (state.duration == null and state.position == null and state.playbackRate == null) return;
        const duration = state.duration orelse return error.TypeError;
        if (std.math.isNan(duration) or duration < 0) return error.TypeError;
        if (state.position) |position| {
            if (!(position >= 0 and position <= duration)) return error.TypeError;
        }
        if (state.playbackRate) |rate| {
            if (rate == 0) return error.TypeError;
        }
    }

    pub fn setMicrophoneActive(_: *MediaSession, _: bool, frame: *Frame) !js.Promise {
        return frame.js.local.?.resolvePromise(js.Undefined{});
    }
    pub fn setCameraActive(_: *MediaSession, _: bool, frame: *Frame) !js.Promise {
        return frame.js.local.?.resolvePromise(js.Undefined{});
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(MediaSession);
        pub const Meta = struct {
            pub const name = "MediaSession";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const metadata = bridge.accessor(MediaSession.getMetadata, MediaSession.setMetadata, .{});
        pub const playbackState = bridge.accessor(MediaSession.getPlaybackState, MediaSession.setPlaybackState, .{});
        pub const setActionHandler = bridge.function(MediaSession.setActionHandler, .{});
        pub const setPositionState = bridge.function(MediaSession.setPositionState, .{});
        pub const setMicrophoneActive = bridge.function(MediaSession.setMicrophoneActive, .{});
        pub const setCameraActive = bridge.function(MediaSession.setCameraActive, .{});
    };
};

const MediaImage = struct {
    src: []const u8,
    sizes: []const u8 = "",
    type: []const u8 = "",
};

pub const MediaMetadata = struct {
    _title: []const u8 = "",
    _artist: []const u8 = "",
    _album: []const u8 = "",
    _artwork: []const MediaImage = &.{},

    const Init = struct {
        title: ?[]const u8 = null,
        artist: ?[]const u8 = null,
        album: ?[]const u8 = null,
        artwork: ?[]const MediaImage = null,
    };

    pub fn init(options: ?Init, frame: *Frame) !*MediaMetadata {
        const opts = options orelse Init{};
        const self = try frame._factory.create(MediaMetadata{
            ._title = try frame.dupeString(opts.title orelse ""),
            ._artist = try frame.dupeString(opts.artist orelse ""),
            ._album = try frame.dupeString(opts.album orelse ""),
        });
        try self.setArtwork(opts.artwork orelse &.{}, frame);
        return self;
    }

    pub fn getTitle(self: *const MediaMetadata) []const u8 {
        return self._title;
    }
    pub fn setTitle(self: *MediaMetadata, value: []const u8, frame: *Frame) !void {
        self._title = try frame.dupeString(value);
    }
    pub fn getArtist(self: *const MediaMetadata) []const u8 {
        return self._artist;
    }
    pub fn setArtist(self: *MediaMetadata, value: []const u8, frame: *Frame) !void {
        self._artist = try frame.dupeString(value);
    }
    pub fn getAlbum(self: *const MediaMetadata) []const u8 {
        return self._album;
    }
    pub fn setAlbum(self: *MediaMetadata, value: []const u8, frame: *Frame) !void {
        self._album = try frame.dupeString(value);
    }
    pub fn getArtwork(self: *const MediaMetadata) []const MediaImage {
        return self._artwork;
    }
    /// Image URLs are resolved against the document; invalid ones are a TypeError.
    pub fn setArtwork(self: *MediaMetadata, artwork: []const MediaImage, frame: *Frame) !void {
        const copy = try frame.arena.alloc(MediaImage, artwork.len);
        for (copy, artwork) |*to, from| {
            const resolved = URL.resolve(frame.call_arena, frame.base(), from.src, .{}) catch return error.TypeError;
            to.* = .{
                .src = try frame.dupeString(resolved),
                .sizes = try frame.dupeString(from.sizes),
                .type = try frame.dupeString(from.type),
            };
        }
        self._artwork = copy;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(MediaMetadata);
        pub const Meta = struct {
            pub const name = "MediaMetadata";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(MediaMetadata.init, .{});
        pub const title = bridge.accessor(MediaMetadata.getTitle, MediaMetadata.setTitle, .{});
        pub const artist = bridge.accessor(MediaMetadata.getArtist, MediaMetadata.setArtist, .{});
        pub const album = bridge.accessor(MediaMetadata.getAlbum, MediaMetadata.setAlbum, .{});
        pub const artwork = bridge.accessor(MediaMetadata.getArtwork, MediaMetadata.setArtwork, .{});
    };
};
