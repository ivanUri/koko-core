//! Remote Playback, Picture-in-Picture and playback quality of media elements.
//! There is no display to move video to, so requests are refused the way a
//! browser without that capability refuses them.

const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const EventTarget = @import("../event/EventTarget.zig");

pub fn registerTypes() []const type {
    return &.{ RemotePlayback, PictureInPictureWindow, VideoPlaybackQuality };
}

pub const RemotePlayback = struct {
    _proto: *EventTarget,
    _on_connecting: ?js.Function.Global = null,
    _on_connect: ?js.Function.Global = null,
    _on_disconnect: ?js.Function.Global = null,

    pub fn getState(_: *const RemotePlayback) []const u8 {
        return "disconnected";
    }
    pub fn watchAvailability(_: *RemotePlayback, _: js.Function, frame: *Frame) !js.Promise {
        return frame.js.local.?.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } });
    }
    pub fn cancelWatchAvailability(_: *RemotePlayback, _: ?i32, frame: *Frame) !js.Promise {
        return frame.js.local.?.resolvePromise(js.Undefined{});
    }
    pub fn prompt(_: *RemotePlayback, frame: *Frame) !js.Promise {
        return frame.js.local.?.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } });
    }

    pub fn getOnConnecting(self: *const RemotePlayback) ?js.Function.Global {
        return self._on_connecting;
    }
    pub fn setOnConnecting(self: *RemotePlayback, callback: ?js.Function.Global) void {
        self._on_connecting = callback;
    }
    pub fn getOnConnect(self: *const RemotePlayback) ?js.Function.Global {
        return self._on_connect;
    }
    pub fn setOnConnect(self: *RemotePlayback, callback: ?js.Function.Global) void {
        self._on_connect = callback;
    }
    pub fn getOnDisconnect(self: *const RemotePlayback) ?js.Function.Global {
        return self._on_disconnect;
    }
    pub fn setOnDisconnect(self: *RemotePlayback, callback: ?js.Function.Global) void {
        self._on_disconnect = callback;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(RemotePlayback);
        pub const Meta = struct {
            pub const name = "RemotePlayback";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const Prototype = EventTarget;
        pub const state = bridge.accessor(RemotePlayback.getState, null, .{});
        pub const watchAvailability = bridge.function(RemotePlayback.watchAvailability, .{});
        pub const cancelWatchAvailability = bridge.function(RemotePlayback.cancelWatchAvailability, .{});
        pub const prompt = bridge.function(RemotePlayback.prompt, .{});
        pub const onconnecting = bridge.accessor(RemotePlayback.getOnConnecting, RemotePlayback.setOnConnecting, .{});
        pub const onconnect = bridge.accessor(RemotePlayback.getOnConnect, RemotePlayback.setOnConnect, .{});
        pub const ondisconnect = bridge.accessor(RemotePlayback.getOnDisconnect, RemotePlayback.setOnDisconnect, .{});
    };
};

/// Exposed for feature detection; no window is ever opened.
pub const PictureInPictureWindow = struct {
    _proto: *EventTarget,

    fn zero(_: *const PictureInPictureWindow) u32 {
        return 0;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(PictureInPictureWindow);
        pub const Meta = struct {
            pub const name = "PictureInPictureWindow";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const width = bridge.accessor(PictureInPictureWindow.zero, null, .{});
        pub const height = bridge.accessor(PictureInPictureWindow.zero, null, .{});
    };
};

pub const VideoPlaybackQuality = struct {
    _creation_time: f64,

    pub fn getCreationTime(self: *const VideoPlaybackQuality) f64 {
        return self._creation_time;
    }
    pub fn getZero(_: *const VideoPlaybackQuality) u32 {
        return 0;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(VideoPlaybackQuality);
        pub const Meta = struct {
            pub const name = "VideoPlaybackQuality";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const creationTime = bridge.accessor(VideoPlaybackQuality.getCreationTime, null, .{});
        pub const totalVideoFrames = bridge.accessor(VideoPlaybackQuality.getZero, null, .{});
        pub const droppedVideoFrames = bridge.accessor(VideoPlaybackQuality.getZero, null, .{});
        pub const corruptedVideoFrames = bridge.accessor(VideoPlaybackQuality.getZero, null, .{});
    };
};
