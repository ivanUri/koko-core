//! The media facing surface that needs no media stack: RTCStatsReport and the
//! static codec capabilities of RTCRtpSender / RTCRtpReceiver. Koko does not
//! send or receive RTP, so no sender or receiver instance is ever created.

const std = @import("std");

const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");

const Codec = struct {
    mimeType: []const u8,
    clockRate: u32,
    channels: ?u16 = null,
    sdpFmtpLine: ?[]const u8 = null,
};

const HeaderExtension = struct { uri: []const u8 };

const Capabilities = struct {
    codecs: []const Codec,
    headerExtensions: []const HeaderExtension,
};

/// Matches the codecs SdpBuilder offers.
const audio: Capabilities = .{
    .codecs = &.{
        .{ .mimeType = "audio/opus", .clockRate = 48000, .channels = 2, .sdpFmtpLine = "minptime=10;useinbandfec=1" },
        .{ .mimeType = "audio/red", .clockRate = 48000, .channels = 2, .sdpFmtpLine = "111/111" },
        .{ .mimeType = "audio/G722", .clockRate = 8000, .channels = 1 },
        .{ .mimeType = "audio/PCMU", .clockRate = 8000, .channels = 1 },
        .{ .mimeType = "audio/PCMA", .clockRate = 8000, .channels = 1 },
        .{ .mimeType = "audio/CN", .clockRate = 8000, .channels = 1 },
        .{ .mimeType = "audio/telephone-event", .clockRate = 48000, .channels = 1 },
        .{ .mimeType = "audio/telephone-event", .clockRate = 8000, .channels = 1 },
    },
    .headerExtensions = &.{
        .{ .uri = "urn:ietf:params:rtp-hdrext:ssrc-audio-level" },
        .{ .uri = "http://www.webrtc.org/experiments/rtp-hdrext/abs-send-time" },
        .{ .uri = "http://www.ietf.org/id/draft-holmer-rmcat-transport-wide-cc-extensions-01" },
        .{ .uri = "urn:ietf:params:rtp-hdrext:sdes:mid" },
    },
};

const video: Capabilities = .{
    .codecs = &.{
        .{ .mimeType = "video/VP8", .clockRate = 90000 },
        .{ .mimeType = "video/rtx", .clockRate = 90000 },
        .{ .mimeType = "video/VP9", .clockRate = 90000, .sdpFmtpLine = "profile-id=0" },
        .{ .mimeType = "video/H264", .clockRate = 90000, .sdpFmtpLine = "level-asymmetry-allowed=1;packetization-mode=1;profile-level-id=42e01f" },
    },
    .headerExtensions = &.{
        .{ .uri = "urn:ietf:params:rtp-hdrext:toffset" },
        .{ .uri = "http://www.webrtc.org/experiments/rtp-hdrext/abs-send-time" },
        .{ .uri = "urn:3gpp:video-orientation" },
        .{ .uri = "urn:ietf:params:rtp-hdrext:sdes:mid" },
    },
};

fn capabilities(kind: []const u8) ?Capabilities {
    if (std.mem.eql(u8, kind, "audio")) return audio;
    if (std.mem.eql(u8, kind, "video")) return video;
    return null;
}

pub const RTCRtpSender = struct {
    _pad: bool = false,

    pub fn getCapabilities(kind: []const u8) ?Capabilities {
        return capabilities(kind);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(RTCRtpSender);
        pub const Meta = struct {
            pub const name = "RTCRtpSender";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
            pub const empty_with_no_proto = true;
        };
        pub const getCapabilities = bridge.function(RTCRtpSender.getCapabilities, .{ .static = true });
    };
};

pub const RTCRtpReceiver = struct {
    _pad: bool = false,

    pub fn getCapabilities(kind: []const u8) ?Capabilities {
        return capabilities(kind);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(RTCRtpReceiver);
        pub const Meta = struct {
            pub const name = "RTCRtpReceiver";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
            pub const empty_with_no_proto = true;
        };
        pub const getCapabilities = bridge.function(RTCRtpReceiver.getCapabilities, .{ .static = true });
    };
};

/// A read only maplike over stats objects keyed by their id.
pub const RTCStatsReport = struct {
    _ids: []const []const u8,
    _values: []const js.Value.Global,

    pub fn getSize(self: *const RTCStatsReport) u32 {
        return @intCast(self._ids.len);
    }

    fn indexOf(self: *const RTCStatsReport, id: []const u8) ?usize {
        for (self._ids, 0..) |candidate, i| {
            if (std.mem.eql(u8, candidate, id)) return i;
        }
        return null;
    }

    pub fn has(self: *const RTCStatsReport, id: []const u8) bool {
        return self.indexOf(id) != null;
    }

    pub fn get(self: *const RTCStatsReport, id: []const u8, frame: *Frame) ?js.Value {
        const index = self.indexOf(id) orelse return null;
        return self._values[index].local(frame.js.local.?);
    }

    pub fn forEach(self: *RTCStatsReport, callback: js.Function, this_arg: ?js.Value, frame: *Frame) !void {
        const local = frame.js.local.?;
        for (self._ids, self._values) |id, value| {
            const args = .{ value.local(local), id, self };
            if (this_arg) |this| {
                try callback.callWithThis(void, this, args);
            } else {
                try callback.call(void, args);
            }
        }
    }

    const Kind = enum { keys, values, entries };

    /// A real Array Iterator over a snapshot, which is safe as the report
    /// never changes.
    fn iterate(self: *const RTCStatsReport, kind: Kind, frame: *Frame) !js.Value {
        const local = frame.js.local.?;
        const array = local.newArray(@intCast(self._ids.len));
        for (self._ids, self._values, 0..) |id, value, i| {
            const index: u32 = @intCast(i);
            switch (kind) {
                .keys => _ = try array.set(index, id, .{}),
                .values => _ = try array.set(index, value.local(local), .{}),
                .entries => {
                    const pair = local.newArray(2);
                    _ = try pair.set(0, id, .{});
                    _ = try pair.set(1, value.local(local), .{});
                    _ = try array.set(index, pair.toValue(), .{});
                },
            }
        }
        const object = js.Object{ .local = local, .handle = @ptrCast(array.handle) };
        const values_method = try object.get("values");
        const function = try values_method.toZig(js.Function);
        return function.callWithThis(js.Value, array.toValue(), .{});
    }

    pub fn keys(self: *const RTCStatsReport, frame: *Frame) !js.Value {
        return self.iterate(.keys, frame);
    }
    pub fn values(self: *const RTCStatsReport, frame: *Frame) !js.Value {
        return self.iterate(.values, frame);
    }
    pub fn entries(self: *const RTCStatsReport, frame: *Frame) !js.Value {
        return self.iterate(.entries, frame);
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(RTCStatsReport);
        pub const Meta = struct {
            pub const name = "RTCStatsReport";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const size = bridge.accessor(RTCStatsReport.getSize, null, .{});
        pub const has = bridge.function(RTCStatsReport.has, .{});
        pub const get = bridge.function(RTCStatsReport.get, .{ .null_as_undefined = true });
        pub const forEach = bridge.function(RTCStatsReport.forEach, .{});
        pub const keys = bridge.function(RTCStatsReport.keys, .{});
        pub const values = bridge.function(RTCStatsReport.values, .{});
        pub const entries = bridge.function(RTCStatsReport.entries, .{});
        pub const symbol_iterator = bridge.iterator(RTCStatsReport.entries, .{});
    };
};
