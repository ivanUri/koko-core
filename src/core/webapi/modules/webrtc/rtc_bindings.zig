// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.

//! RTCPeerConnection (W3C WebRTC §4): signaling state machine, descriptions
//! and the objects script sees. Data channels work end to end; audio and video
//! are negotiated in SDP only, as Koko has no RTP media stack.
//!
//! The wrapper lives as long as its frame. `close()` stops the transports but
//! keeps the object usable; the frame teardown calls `destroy`, which frees
//! the native side.

const std = @import("std");

const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const EventTarget = @import("../event/EventTarget.zig");
const RTCDataChannelEvent = @import("../event/data/RTCDataChannelEvent.zig");
const Transport = @import("../net/rtc/RTCPeerConnection.zig");
const SdpBuilder = @import("../net/rtc/SdpBuilder.zig");
const SdpParser = @import("../net/rtc/SdpParser.zig");
const description = @import("description.zig");
const transports = @import("transports.zig");
const media = @import("media.zig");
const String = @import("../../../../support/string.zig").String;

pub const RTCDataChannelJs = @import("data_channel.zig");
pub const RTCSessionDescription = description.RTCSessionDescription;
pub const RTCIceCandidate = description.RTCIceCandidate;
pub const RTCPeerConnectionIceEvent = description.RTCPeerConnectionIceEvent;
const RTCSctpTransport = transports.RTCSctpTransport;
const RTCDtlsTransport = transports.RTCDtlsTransport;
const RTCIceTransport = transports.RTCIceTransport;
const SdpType = description.SdpType;

pub fn registerTypes() []const type {
    return &.{
        RTCPeerConnectionJs,
        RTCDataChannelJs,
        RTCSessionDescription,
        RTCIceCandidate,
        RTCPeerConnectionIceEvent,
        RTCSctpTransport,
        RTCDtlsTransport,
        RTCIceTransport,
        media.RTCRtpSender,
        media.RTCRtpReceiver,
        media.RTCStatsReport,
    };
}

const SignalingState = enum {
    stable,
    @"have-local-offer",
    @"have-remote-offer",
    @"have-local-pranswer",
    @"have-remote-pranswer",
    closed,
};

const ConnectionState = enum { new, connecting, connected, disconnected, failed, closed };

const DescriptionInit = struct {
    type: ?[]const u8 = null,
    sdp: ?[]const u8 = null,
};

const DataChannelInit = struct {
    ordered: bool = true,
    maxPacketLifeTime: ?u16 = null,
    maxRetransmits: ?u16 = null,
    protocol: []const u8 = "",
    negotiated: bool = false,
    id: ?u16 = null,
};

const IceServer = struct {
    urls: []const []const u8,
    username: ?[]const u8,
    credential: ?[]const u8,
};

pub const RTCPeerConnectionJs = struct {
    _proto: *EventTarget,
    _frame: *Frame,
    _native: ?*Transport,

    _ice_servers: []const IceServer = &.{},
    _ice_transport_policy: []const u8 = "all",
    _bundle_policy: []const u8 = "balanced",

    _signaling_state: SignalingState = .stable,
    _ice_gathering_state: []const u8 = "new",
    _ice_connection_state: []const u8 = "new",
    _connection_state: ConnectionState = .new,
    _dtls_connected: bool = false,
    _dtls_failed: bool = false,

    _pending_local: ?*RTCSessionDescription = null,
    _current_local: ?*RTCSessionDescription = null,
    _pending_remote: ?*RTCSessionDescription = null,
    _current_remote: ?*RTCSessionDescription = null,
    _last_offer: []const u8 = "",
    _last_answer: []const u8 = "",
    /// `a=candidate` lines gathered so far, added to the local description.
    _local_candidates: std.ArrayList(u8) = .empty,
    _local_address: []const u8 = "",

    _session_id: u64 = 0,
    _session_version: u64 = 1,
    _offer_audio: bool = false,
    _offer_video: bool = false,

    _channels: std.ArrayList(*RTCDataChannelJs) = .empty,
    _next_channel_id: u32 = 1,
    _negotiation_needed: bool = false,
    _sctp: ?*RTCSctpTransport = null,

    _on_negotiation_needed: ?js.Function.Global = null,
    _on_ice_candidate: ?js.Function.Global = null,
    _on_ice_candidate_error: ?js.Function.Global = null,
    _on_signaling_state_change: ?js.Function.Global = null,
    _on_ice_connection_state_change: ?js.Function.Global = null,
    _on_ice_gathering_state_change: ?js.Function.Global = null,
    _on_connection_state_change: ?js.Function.Global = null,
    _on_data_channel: ?js.Function.Global = null,
    _on_track: ?js.Function.Global = null,

    pub fn constructor(config: ?js.Value, frame: *Frame) !*RTCPeerConnectionJs {
        var self_value: RTCPeerConnectionJs = .{ ._proto = undefined, ._frame = frame, ._native = null };
        try self_value.parseConfig(config);

        var urls: std.ArrayList([]const u8) = .empty;
        for (self_value._ice_servers) |server| try urls.appendSlice(frame.call_arena, server.urls);

        // RTCPeerConnection is part of the browser network context. An HTTP
        // proxy cannot relay its UDP/STUN traffic, therefore direct candidate
        // gathering must be disabled rather than bypassing that context.
        const policy = frame.loadedProfile().persona.webRtcPolicy(
            frame._session.browser.http_client.currentProxy() != null,
        );
        const native = try Transport.create(.{
            .ice_server_urls = urls.items,
            .allow_non_proxied_udp = policy.allow_non_proxied_udp,
        });
        errdefer native.destroy();

        self_value._native = native;
        self_value._session_id = @import("../../../../support/datetime.zig").milliTimestamp(.monotonic);
        const self = try frame._factory.eventTarget(self_value);

        try frame.registerRtcPeerConnection(self);
        frame._session.browser.http_client.trackRtcPeerConnection();
        return self;
    }

    fn parseConfig(self: *RTCPeerConnectionJs, config: ?js.Value) !void {
        const value = config orelse return;
        if (value.isNullOrUndefined()) return;
        if (!value.isObject()) return error.TypeError;
        const arena = self._frame.arena;
        const object = value.toObject();

        const policy = try object.get("iceTransportPolicy");
        if (!policy.isUndefined()) self._ice_transport_policy = try oneOf(policy, &.{ "all", "relay" });
        const bundle = try object.get("bundlePolicy");
        if (!bundle.isUndefined()) self._bundle_policy = try oneOf(bundle, &.{ "balanced", "max-compat", "max-bundle" });

        const servers = try object.get("iceServers");
        if (servers.isUndefined()) return;
        if (!servers.isArray()) return error.TypeError;
        var array = servers.toArray();
        var list: std.ArrayList(IceServer) = .empty;
        var i: u32 = 0;
        while (i < array.len()) : (i += 1) {
            const entry = try array.get(i);
            if (!entry.isObject()) return error.TypeError;
            const server = entry.toObject();
            var urls_value = try server.get("urls");
            if (urls_value.isUndefined()) urls_value = try server.get("url");

            var urls: std.ArrayList([]const u8) = .empty;
            if (urls_value.isArray()) {
                var urls_array = urls_value.toArray();
                var j: u32 = 0;
                while (j < urls_array.len()) : (j += 1) {
                    try urls.append(arena, try parseIceUrl(try urls_array.get(j), arena));
                }
            } else {
                if (urls_value.isUndefined()) return error.TypeError;
                try urls.append(arena, try parseIceUrl(urls_value, arena));
            }

            const username = try server.get("username");
            const credential = try server.get("credential");
            try list.append(arena, .{
                .urls = urls.items,
                .username = if (username.isUndefined()) null else try username.toStringSliceWithAlloc(arena),
                .credential = if (credential.isUndefined()) null else try credential.toStringSliceWithAlloc(arena),
            });
        }
        self._ice_servers = list.items;
    }

    fn parseIceUrl(value: js.Value, arena: std.mem.Allocator) ![]const u8 {
        const url = try value.toStringSliceWithAlloc(arena);
        for ([_][]const u8{ "stun:", "stuns:", "turn:", "turns:" }) |scheme| {
            if (std.mem.startsWith(u8, url, scheme) and url.len > scheme.len) return url;
        }
        return error.SyntaxError;
    }

    fn oneOf(value: js.Value, comptime allowed: []const []const u8) ![]const u8 {
        const text = try value.toStringSlice();
        inline for (allowed) |item| {
            if (std.mem.eql(u8, text, item)) return item;
        }
        return error.TypeError;
    }

    pub fn getConfiguration(self: *const RTCPeerConnectionJs) struct {
        iceServers: []const IceServer,
        iceTransportPolicy: []const u8,
        bundlePolicy: []const u8,
        rtcpMuxPolicy: []const u8,
        iceCandidatePoolSize: u32,
    } {
        return .{
            .iceServers = self._ice_servers,
            .iceTransportPolicy = self._ice_transport_policy,
            .bundlePolicy = self._bundle_policy,
            .rtcpMuxPolicy = "require",
            .iceCandidatePoolSize = 0,
        };
    }

    /// The new servers apply to the next gathering; ours happens once, so only
    /// the reported configuration changes afterwards.
    pub fn setConfiguration(self: *RTCPeerConnectionJs, config: ?js.Value) !void {
        if (self._signaling_state == .closed) return error.InvalidStateError;
        try self.parseConfig(config);
    }

    pub fn createOffer(self: *RTCPeerConnectionJs, options: ?js.Value, frame: *Frame) !js.Promise {
        const local = frame.js.local.?;
        if (self._signaling_state == .closed) return local.rejectPromise(invalid_state);
        if (options) |value| if (value.isObject()) {
            const object = value.toObject();
            const audio = try object.get("offerToReceiveAudio");
            if (!audio.isUndefined()) self._offer_audio = audio.toBool();
            const video = try object.get("offerToReceiveVideo");
            if (!video.isUndefined()) self._offer_video = video.toBool();
        };
        const sdp = try self.buildSdp(.offer);
        return local.resolvePromise(.{ .type = "offer", .sdp = sdp });
    }

    pub fn createAnswer(self: *RTCPeerConnectionJs, _: ?js.Value, frame: *Frame) !js.Promise {
        const local = frame.js.local.?;
        if (self._signaling_state != .@"have-remote-offer" and self._signaling_state != .@"have-local-pranswer") {
            return local.rejectPromise(invalid_state);
        }
        const sdp = try self.buildSdp(.answer);
        return local.resolvePromise(.{ .type = "answer", .sdp = sdp });
    }

    const invalid_state: js.PromiseResolver.RejectError = .{ .dom_exception = .{ .err = error.InvalidStateError } };

    fn buildSdp(self: *RTCPeerConnectionJs, kind: enum { offer, answer }) ![]const u8 {
        const native = self._native orelse return error.InvalidStateError;

        var include_audio = self._offer_audio;
        var include_video = self._offer_video;
        var include_data = self._channels.items.len > 0 or self._sctp != null;
        if (kind == .answer) {
            // An answer carries the same media sections as the offer.
            const offer = (self._pending_remote orelse return error.InvalidStateError)._sdp;
            include_audio = std.mem.indexOf(u8, offer, "m=audio ") != null;
            include_video = std.mem.indexOf(u8, offer, "m=video ") != null;
            include_data = std.mem.indexOf(u8, offer, "m=application ") != null;
        }

        var out: std.ArrayList(u8) = .empty;
        defer out.deinit(std.heap.page_allocator);
        const sdp = try SdpBuilder.build(&out, .{
            .local_ufrag = native.localUfrag(),
            .local_pwd = native.localPwd(),
            .fingerprint = native.fingerprint(),
            .setup = if (kind == .offer) .actpass else self.answerSetup(),
            .sctp_port = 5000,
            .max_message_size = 262144,
            .role = if (kind == .offer) .offerer else .answerer,
            .candidates = &.{},
            .session_id = self._session_id,
            .session_version = self._session_version,
            .include_audio = include_audio,
            .include_video = include_video,
            .include_datachannel = include_data,
        });
        self._session_version += 1;

        const owned = try self._frame.arena.dupe(u8, sdp);
        switch (kind) {
            .offer => self._last_offer = owned,
            .answer => self._last_answer = owned,
        }
        return owned;
    }

    fn answerSetup(self: *const RTCPeerConnectionJs) SdpBuilder.DtlsSetup {
        const offer = self._pending_remote orelse return .active;
        return if (std.mem.indexOf(u8, offer._sdp, "a=setup:active") != null) .passive else .active;
    }

    pub fn setLocalDescription(self: *RTCPeerConnectionJs, init_: ?js.Value, frame: *Frame) !js.Promise {
        const local = frame.js.local.?;
        const state = self._signaling_state;
        if (state == .closed) return local.rejectPromise(invalid_state);

        const init = descriptionInit(init_) catch return local.rejectPromise(.{ .type_error = "invalid RTCSessionDescription" });
        const sdp_type: SdpType = if (init.type) |name|
            SdpType.parse(name) orelse return local.rejectPromise(.{ .type_error = "invalid description type" })
        else switch (state) {
            .stable, .@"have-local-offer", .@"have-remote-pranswer" => .offer,
            else => .answer,
        };

        const allowed = switch (sdp_type) {
            .offer => state == .stable or state == .@"have-local-offer",
            .answer, .pranswer => state == .@"have-remote-offer" or state == .@"have-local-pranswer",
            .rollback => state == .@"have-local-offer" or state == .@"have-local-pranswer",
        };
        if (!allowed) return local.rejectPromise(invalid_state);

        if (sdp_type == .rollback) {
            self._pending_local = null;
            self._pending_remote = null;
            try self.setSignalingState(.stable);
            return local.resolvePromise(js.Undefined{});
        }

        var sdp = init.sdp orelse "";
        if (sdp.len == 0) sdp = switch (sdp_type) {
            .offer => try self.buildSdp(.offer),
            else => try self.buildSdp(.answer),
        };
        const desc = try self.newDescription(sdp_type, sdp);

        switch (sdp_type) {
            .offer => {
                self._pending_local = desc;
                self._negotiation_needed = false;
                try self.setSignalingState(.@"have-local-offer");
            },
            .pranswer => {
                self._pending_local = desc;
                try self.setSignalingState(.@"have-local-pranswer");
            },
            .answer => {
                self._current_local = desc;
                self._current_remote = self._pending_remote;
                self._pending_local = null;
                self._pending_remote = null;
                try self.setSignalingState(.stable);
            },
            .rollback => unreachable,
        }

        // Without a media section there is no transport to gather for.
        if (std.mem.indexOf(u8, desc._sdp, "\nm=") != null) {
            try self.ensureSctp(desc._sdp);
            if (self._native) |native| try native.startGathering();
        }
        return local.resolvePromise(js.Undefined{});
    }

    pub fn setRemoteDescription(self: *RTCPeerConnectionJs, init_: ?js.Value, frame: *Frame) !js.Promise {
        const local = frame.js.local.?;
        const state = self._signaling_state;
        if (state == .closed) return local.rejectPromise(invalid_state);

        const init = descriptionInit(init_) catch return local.rejectPromise(.{ .type_error = "invalid RTCSessionDescription" });
        const sdp_type = SdpType.parse(init.type orelse "") orelse {
            return local.rejectPromise(.{ .type_error = "description type is required" });
        };

        const allowed = switch (sdp_type) {
            // An offer received over our own offer rolls ours back first.
            .offer => state == .stable or state == .@"have-local-offer" or state == .@"have-remote-offer",
            .answer, .pranswer => state == .@"have-local-offer" or state == .@"have-remote-pranswer",
            .rollback => state == .@"have-remote-offer" or state == .@"have-remote-pranswer",
        };
        if (!allowed) return local.rejectPromise(invalid_state);

        if (sdp_type == .rollback) {
            self._pending_local = null;
            self._pending_remote = null;
            try self.setSignalingState(.stable);
            return local.resolvePromise(js.Undefined{});
        }

        const sdp = init.sdp orelse "";
        if (!std.mem.startsWith(u8, sdp, "v=0")) {
            return local.rejectPromise(.{ .dom_exception = .{ .err = error.OperationError } });
        }
        const has_media = std.mem.indexOf(u8, sdp, "\nm=") != null;
        if (has_media) {
            _ = SdpParser.parse(sdp) catch return local.rejectPromise(.{ .dom_exception = .{ .err = error.InvalidAccessError } });
        }
        const desc = try self.newDescription(sdp_type, sdp);

        if (sdp_type == .offer and state == .@"have-local-offer") {
            self._pending_local = null;
            try self.setSignalingState(.stable);
        }

        if (has_media) {
            if (self._native) |native| try native.setRemoteDescription(desc._sdp, sdp_type == .offer);
            try self.ensureSctp(desc._sdp);
            if (self._sctp) |sctp| {
                const ice = sctp._dtls._ice;
                ice._controlled = sdp_type == .offer;
            }
        }

        switch (sdp_type) {
            .offer => {
                self._pending_remote = desc;
                try self.setSignalingState(.@"have-remote-offer");
            },
            .pranswer => {
                self._pending_remote = desc;
                try self.setSignalingState(.@"have-remote-pranswer");
            },
            .answer => {
                self._current_remote = desc;
                self._current_local = self._pending_local;
                self._pending_local = null;
                self._pending_remote = null;
                try self.setSignalingState(.stable);
            },
            .rollback => unreachable,
        }
        return local.resolvePromise(js.Undefined{});
    }

    /// Accepts an RTCSessionDescription or a plain `{type, sdp}` object.
    fn descriptionInit(value_: ?js.Value) !DescriptionInit {
        const value = value_ orelse return .{};
        if (value.isNullOrUndefined()) return .{};
        if (!value.isObject()) return error.TypeError;
        const object = value.toObject();
        const type_value = try object.get("type");
        const sdp_value = try object.get("sdp");
        const arena = value.local.call_arena;
        return .{
            .type = if (type_value.isUndefined()) null else try type_value.toStringSliceWithAlloc(arena),
            .sdp = if (sdp_value.isUndefined()) null else try sdp_value.toStringSliceWithAlloc(arena),
        };
    }

    fn newDescription(self: *RTCPeerConnectionJs, sdp_type: SdpType, sdp: []const u8) !*RTCSessionDescription {
        return self._frame._factory.create(RTCSessionDescription{
            ._type = sdp_type,
            ._sdp = try self._frame.arena.dupe(u8, sdp),
        });
    }

    fn ensureSctp(self: *RTCPeerConnectionJs, sdp: []const u8) !void {
        if (self._sctp != null or std.mem.indexOf(u8, sdp, "m=application ") == null) return;
        const factory = self._frame._factory;
        const ice = try factory.eventTarget(RTCIceTransport{
            ._proto = undefined,
            ._gathering_state = self._ice_gathering_state,
        });
        const dtls = try factory.eventTarget(RTCDtlsTransport{ ._proto = undefined, ._ice = ice });
        self._sctp = try factory.eventTarget(RTCSctpTransport{ ._proto = undefined, ._dtls = dtls });
    }

    pub fn addIceCandidate(self: *RTCPeerConnectionJs, candidate_: ?js.Value, frame: *Frame) !js.Promise {
        const local = frame.js.local.?;
        if (self._signaling_state == .closed) return local.rejectPromise(invalid_state);
        // No candidate, or an empty one, signals end-of-candidates.
        const value = candidate_ orelse return local.resolvePromise(js.Undefined{});
        if (value.isNullOrUndefined()) return local.resolvePromise(js.Undefined{});
        if (!value.isObject()) return local.rejectPromise(.{ .type_error = "invalid RTCIceCandidate" });

        const object = value.toObject();
        const text_value = try object.get("candidate");
        const text = if (text_value.isUndefined()) "" else try text_value.toStringSliceWithAlloc(frame.call_arena);
        if (text.len == 0) return local.resolvePromise(js.Undefined{});

        const mid = try object.get("sdpMid");
        const index = try object.get("sdpMLineIndex");
        if (mid.isNullOrUndefined() and index.isNullOrUndefined()) {
            return local.rejectPromise(.{ .type_error = "sdpMid and sdpMLineIndex are both null" });
        }
        if (self._pending_remote == null and self._current_remote == null) {
            return local.rejectPromise(invalid_state);
        }
        if (!std.mem.startsWith(u8, text, "candidate:") and !std.mem.startsWith(u8, text, "a=candidate:")) {
            return local.rejectPromise(.{ .dom_exception = .{ .err = error.OperationError } });
        }
        if (self._native) |native| try native.addIceCandidate(text);
        return local.resolvePromise(js.Undefined{});
    }

    pub fn restartIce(_: *RTCPeerConnectionJs) void {
        // ICE restart needs new credentials and a new gathering round, which
        // the transport does not support yet.
    }

    pub fn createDataChannel(self: *RTCPeerConnectionJs, label: []const u8, options_: ?DataChannelInit) !*RTCDataChannelJs {
        const native = self._native orelse return error.InvalidStateError;
        if (self._signaling_state == .closed) return error.InvalidStateError;
        const options = options_ orelse DataChannelInit{};
        if (label.len > 65535 or options.protocol.len > 65535) return error.TypeError;
        if (options.maxPacketLifeTime != null and options.maxRetransmits != null) return error.TypeError;
        if (options.negotiated) {
            const id = options.id orelse return error.TypeError;
            if (id == 65535) return error.TypeError;
            for (self._channels.items) |channel| {
                if (channel._stream_id == id and channel._ready_state != .closed) return error.OperationError;
            }
        }

        const first = self._channels.items.len == 0;
        const channel = try self.newChannel(self._next_channel_id, label, options.protocol);
        self._next_channel_id += 1;
        channel._ordered = options.ordered;
        channel._max_retransmits = options.maxRetransmits;
        channel._max_packet_life_time = options.maxPacketLifeTime;
        channel._negotiated = options.negotiated;
        channel._stream_id = if (options.negotiated) options.id else null;

        try native.createChannel(.{
            .id = channel._channel_id,
            .label = @constCast(channel._label),
            .protocol = @constCast(channel._protocol),
            .ordered = options.ordered,
            .max_retransmits = options.maxRetransmits,
            .max_packet_life_time = options.maxPacketLifeTime,
            .negotiated_stream_id = channel._stream_id,
        });
        try self._channels.append(self._frame.arena, channel);
        if (first and self._sctp == null) self._negotiation_needed = true;
        return channel;
    }

    fn newChannel(self: *RTCPeerConnectionJs, id: u32, label: []const u8, protocol: []const u8) !*RTCDataChannelJs {
        const arena = self._frame.arena;
        return self._frame._factory.eventTarget(RTCDataChannelJs{
            ._proto = undefined,
            ._frame = self._frame,
            ._transport = self._native.?,
            ._channel_id = id,
            ._label = try arena.dupe(u8, label),
            ._protocol = try arena.dupe(u8, protocol),
        });
    }

    fn findChannel(self: *const RTCPeerConnectionJs, id: u32) ?*RTCDataChannelJs {
        for (self._channels.items) |channel| {
            if (channel._channel_id == id) return channel;
        }
        return null;
    }

    pub fn getSenders(_: *const RTCPeerConnectionJs) []const u32 {
        return &.{};
    }
    pub fn getReceivers(_: *const RTCPeerConnectionJs) []const u32 {
        return &.{};
    }
    pub fn getTransceivers(_: *const RTCPeerConnectionJs) []const u32 {
        return &.{};
    }

    /// Statistics Koko actually has: the connection and its data channels.
    pub fn getStats(self: *RTCPeerConnectionJs, _: ?js.Value, frame: *Frame) !js.Promise {
        const local = frame.js.local.?;
        const arena = frame.arena;
        const timestamp: f64 = @floatFromInt(@import("../../../../support/datetime.zig").milliTimestamp(.clock));

        var ids: std.ArrayList([]const u8) = .empty;
        var values: std.ArrayList(js.Value.Global) = .empty;

        var opened: u32 = 0;
        var closed: u32 = 0;
        for (self._channels.items) |channel| {
            if (channel._stream_id != null and channel._ready_state != .connecting) opened += 1;
            if (channel._ready_state == .closed) closed += 1;
            const id = try std.fmt.allocPrint(arena, "D{d}", .{channel._channel_id});
            const value = try local.zigValueToJs(.{
                .id = id,
                .type = "data-channel",
                .timestamp = timestamp,
                .label = channel._label,
                .protocol = channel._protocol,
                .dataChannelIdentifier = channel._stream_id,
                .state = channel.getReadyState(),
            }, .{});
            try ids.append(arena, id);
            try values.append(arena, try value.persist());
        }
        const connection = try local.zigValueToJs(.{
            .id = "P",
            .type = "peer-connection",
            .timestamp = timestamp,
            .dataChannelsOpened = opened,
            .dataChannelsClosed = closed,
        }, .{});
        try ids.append(arena, "P");
        try values.append(arena, try connection.persist());

        const report = try frame._factory.create(media.RTCStatsReport{ ._ids = ids.items, ._values = values.items });
        return local.resolvePromise(report);
    }

    /// Closes the connection. The object stays usable for reading state.
    pub fn close(self: *RTCPeerConnectionJs) void {
        if (self._signaling_state == .closed) return;
        self._signaling_state = .closed;
        self._ice_connection_state = "closed";
        self._connection_state = .closed;
        for (self._channels.items) |channel| channel.abandon();
        if (self._sctp) |sctp| {
            sctp._state = "closed";
            sctp._dtls._state = "closed";
            sctp._dtls._ice._state = "closed";
        }
        if (self._native) |native| native.shutdown();
        self._frame._session.browser.http_client.untrackRtcPeerConnection();
    }

    /// Frame teardown only.
    pub fn destroy(self: *RTCPeerConnectionJs) void {
        self.close();
        const native = self._native orelse return;
        self._native = null;
        native.destroy();
    }

    pub fn drainEvents(self: *RTCPeerConnectionJs) void {
        const native = self._native orelse return;
        if (self._signaling_state == .closed) return;

        if (self._negotiation_needed and self._signaling_state == .stable) {
            self._negotiation_needed = false;
            self.fire("negotiationneeded", self._on_negotiation_needed) catch {};
        }

        var node = native.takeEvents();
        while (node) |current| {
            node = current.next;
            defer current.destroy(Transport.allocator);
            // A handler may have closed the connection.
            if (self._signaling_state == .closed) continue;
            self.handleEvent(current.event) catch |err| {
                @import("../../../../support/log.zig").warn(.webrtc, "event dispatch failed", .{ .err = err });
            };
        }
    }

    fn handleEvent(self: *RTCPeerConnectionJs, event: Transport.Event) !void {
        const page = self._frame._page;
        switch (event) {
            .ice_candidate => |candidate| {
                if (std.mem.eql(u8, self._ice_gathering_state, "new")) try self.setGatheringState("gathering");
                try self.onLocalCandidate(candidate);
            },
            .ice_gathering_complete => {
                if (std.mem.eql(u8, self._ice_gathering_state, "new")) try self.setGatheringState("gathering");
                try self.setGatheringState("complete");
                const end = try RTCPeerConnectionIceEvent.initTrusted(comptime .wrap("icecandidate"), .{ .candidate = null }, page);
                try self._frame._event_manager.dispatchDirect(self._proto, end.asEvent(), self._on_ice_candidate, .{ .context = "RTCPeerConnection icecandidate end" });
            },
            .ice_connection_state => |state| {
                const name = @tagName(state);
                if (std.mem.eql(u8, self._ice_connection_state, name)) return;
                // Spec order: checking always precedes a connected state.
                if (state == .connected and std.mem.eql(u8, self._ice_connection_state, "new")) {
                    try self.setIceConnectionState("checking");
                }
                try self.setIceConnectionState(name);
                try self.updateConnectionState();
            },
            .dtls_state => |state| {
                self._dtls_connected = state == .connected;
                self._dtls_failed = state == .failed;
                if (self._sctp) |sctp| {
                    sctp._dtls._state = @tagName(state);
                    try transports.fire(sctp._dtls._proto, self._frame, "statechange", sctp._dtls._on_state_change);
                }
                try self.updateConnectionState();
            },
            .sctp_state => |state| if (self._sctp) |sctp| {
                if (std.mem.eql(u8, sctp._state, @tagName(state))) return;
                sctp._state = @tagName(state);
                try transports.fire(sctp._proto, self._frame, "statechange", sctp._on_state_change);
            },
            .channel_open => |open| if (self.findChannel(open.id)) |channel| {
                try channel.onOpen(open.stream_id);
            },
            .channel_remote => |remote| {
                const channel = try self.newChannel(remote.id, remote.label, remote.protocol);
                channel._ordered = remote.ordered;
                channel._max_retransmits = remote.max_retransmits;
                channel._max_packet_life_time = remote.max_packet_life_time;
                channel._stream_id = remote.stream_id;
                channel._ready_state = .open;
                try self._channels.append(self._frame.arena, channel);
                try self.dispatchDataChannel(channel);
                // The handler had its chance to add listeners.
                try transports.fire(channel._proto, self._frame, "open", channel._on_open);
            },
            .channel_data => |data| if (self.findChannel(data.id)) |channel| {
                try channel.onData(data.binary, data.data);
            },
            .channel_sent => |sent| if (self.findChannel(sent.id)) |channel| {
                try channel.onSent(sent.len);
            },
            .channel_closed => |id| if (self.findChannel(id)) |channel| {
                try channel.onClosed();
            },
        }
    }

    fn dispatchDataChannel(self: *RTCPeerConnectionJs, channel: *RTCDataChannelJs) !void {
        const local = self._frame.js.local orelse {
            var scope: js.Local.Scope = undefined;
            self._frame.js.localScope(&scope);
            defer scope.deinit();
            return self.dispatchDataChannelIn(&scope.local, channel);
        };
        return self.dispatchDataChannelIn(local, channel);
    }

    fn dispatchDataChannelIn(self: *RTCPeerConnectionJs, local: *const js.Local, channel: *RTCDataChannelJs) !void {
        const value = try (try local.zigValueToJs(channel, .{})).temp();
        const event = try RTCDataChannelEvent.init("datachannel", .{ .channel = value }, self._frame._page);
        event.asEvent()._is_trusted = true;
        // Drop the creator reference held by the script constructor path.
        defer event.asEvent().releaseRef(self._frame._page);
        try self._frame._event_manager.dispatchDirect(self._proto, event.asEvent(), self._on_data_channel, .{ .context = "RTCPeerConnection datachannel" });
    }

    fn onLocalCandidate(self: *RTCPeerConnectionJs, candidate: anytype) !void {
        const arena = self._frame.arena;
        const has_related = candidate.related_address_len > 0;
        const address = candidate.address[0..candidate.address_len];

        var buf: [512]u8 = undefined;
        const line = try SdpBuilder.formatCandidateLine(&buf, .{
            .foundation = candidate.foundation[0..candidate.foundation_len],
            .component = candidate.component,
            .transport = @tagName(candidate.protocol),
            .priority = candidate.priority,
            .address = address,
            .port = candidate.port,
            .typ = @tagName(candidate.typ),
            .related_address = if (has_related) candidate.related_address[0..candidate.related_address_len] else null,
            .related_port = if (has_related) candidate.related_port else null,
        });
        try self._local_candidates.appendSlice(arena, line);
        if (self._local_address.len == 0) self._local_address = try arena.dupe(u8, address);

        const value = try RTCIceCandidate.create(.{
            .candidate = std.mem.trim(u8, line["a=".len..], "\r\n"),
            .sdpMid = "0",
            .sdpMLineIndex = 0,
            .usernameFragment = if (self._native) |native| native.localUfrag() else null,
        }, self._frame);
        const event = try RTCPeerConnectionIceEvent.initTrusted(comptime .wrap("icecandidate"), .{ .candidate = value }, self._frame._page);
        try self._frame._event_manager.dispatchDirect(self._proto, event.asEvent(), self._on_ice_candidate, .{ .context = "RTCPeerConnection icecandidate" });
    }

    /// The description with the candidates gathered so far.
    fn withCandidates(self: *RTCPeerConnectionJs, desc: *RTCSessionDescription) !*RTCSessionDescription {
        if (self._local_candidates.items.len == 0) return desc;
        const marker = "c=IN IP4 0.0.0.0\r\n";
        const at = std.mem.indexOf(u8, desc._sdp, marker) orelse return desc;
        const arena = self._frame.call_arena;
        const connection = if (std.mem.indexOfScalar(u8, self._local_address, ':') == null)
            try std.fmt.allocPrint(arena, "c=IN IP4 {s}\r\n", .{self._local_address})
        else
            try std.fmt.allocPrint(arena, "c=IN IP6 {s}\r\n", .{self._local_address});
        const sdp = try std.mem.concat(arena, u8, &.{
            desc._sdp[0..at],
            connection,
            self._local_candidates.items,
            desc._sdp[at + marker.len ..],
        });
        return self.newDescription(desc._type, sdp);
    }

    fn updateConnectionState(self: *RTCPeerConnectionJs) !void {
        const ice = self._ice_connection_state;
        const ice_up = std.mem.eql(u8, ice, "connected") or std.mem.eql(u8, ice, "completed");
        const next: ConnectionState = if (self._dtls_failed or std.mem.eql(u8, ice, "failed"))
            .failed
        else if (std.mem.eql(u8, ice, "disconnected"))
            .disconnected
        else if (ice_up and self._dtls_connected)
            .connected
        else if (ice_up or std.mem.eql(u8, ice, "checking"))
            .connecting
        else
            .new;
        if (next == self._connection_state) return;
        self._connection_state = next;
        try self.fire("connectionstatechange", self._on_connection_state_change);
    }

    fn setSignalingState(self: *RTCPeerConnectionJs, state: SignalingState) !void {
        if (self._signaling_state == state) return;
        self._signaling_state = state;
        try self.fire("signalingstatechange", self._on_signaling_state_change);
    }

    fn setIceConnectionState(self: *RTCPeerConnectionJs, state: []const u8) !void {
        self._ice_connection_state = state;
        if (self._sctp) |sctp| {
            const ice = sctp._dtls._ice;
            ice._state = state;
            try transports.fire(ice._proto, self._frame, "statechange", ice._on_state_change);
        }
        try self.fire("iceconnectionstatechange", self._on_ice_connection_state_change);
    }

    fn setGatheringState(self: *RTCPeerConnectionJs, state: []const u8) !void {
        if (std.mem.eql(u8, self._ice_gathering_state, state)) return;
        self._ice_gathering_state = state;
        if (self._sctp) |sctp| {
            const ice = sctp._dtls._ice;
            ice._gathering_state = state;
            try transports.fire(ice._proto, self._frame, "gatheringstatechange", ice._on_gathering_state_change);
        }
        try self.fire("icegatheringstatechange", self._on_ice_gathering_state_change);
    }

    fn fire(self: *RTCPeerConnectionJs, name: []const u8, handler: ?js.Function.Global) !void {
        try transports.fire(self._proto, self._frame, name, handler);
    }

    pub fn getLocalDescription(self: *RTCPeerConnectionJs) !?*RTCSessionDescription {
        return self.optionalWithCandidates(self._pending_local orelse self._current_local);
    }
    pub fn getCurrentLocalDescription(self: *RTCPeerConnectionJs) !?*RTCSessionDescription {
        return self.optionalWithCandidates(self._current_local);
    }
    pub fn getPendingLocalDescription(self: *RTCPeerConnectionJs) !?*RTCSessionDescription {
        return self.optionalWithCandidates(self._pending_local);
    }
    fn optionalWithCandidates(self: *RTCPeerConnectionJs, desc: ?*RTCSessionDescription) !?*RTCSessionDescription {
        return try self.withCandidates(desc orelse return null);
    }
    pub fn getRemoteDescription(self: *const RTCPeerConnectionJs) ?*RTCSessionDescription {
        return self._pending_remote orelse self._current_remote;
    }
    pub fn getCurrentRemoteDescription(self: *const RTCPeerConnectionJs) ?*RTCSessionDescription {
        return self._current_remote;
    }
    pub fn getPendingRemoteDescription(self: *const RTCPeerConnectionJs) ?*RTCSessionDescription {
        return self._pending_remote;
    }
    pub fn getSignalingState(self: *const RTCPeerConnectionJs) []const u8 {
        return @tagName(self._signaling_state);
    }
    pub fn getIceGatheringState(self: *const RTCPeerConnectionJs) []const u8 {
        return self._ice_gathering_state;
    }
    pub fn getIceConnectionState(self: *const RTCPeerConnectionJs) []const u8 {
        return self._ice_connection_state;
    }
    pub fn getConnectionState(self: *const RTCPeerConnectionJs) []const u8 {
        return @tagName(self._connection_state);
    }
    pub fn getCanTrickleIceCandidates(self: *const RTCPeerConnectionJs) ?bool {
        const desc = self.getRemoteDescription() orelse return null;
        return std.mem.indexOf(u8, desc._sdp, "trickle") != null;
    }
    pub fn getSctp(self: *const RTCPeerConnectionJs) ?*RTCSctpTransport {
        return self._sctp;
    }

    pub fn getOnNegotiationNeeded(self: *const RTCPeerConnectionJs) ?js.Function.Global {
        return self._on_negotiation_needed;
    }
    pub fn setOnNegotiationNeeded(self: *RTCPeerConnectionJs, cb: ?js.Function.Global) void {
        self._on_negotiation_needed = cb;
    }
    pub fn getOnIceCandidate(self: *const RTCPeerConnectionJs) ?js.Function.Global {
        return self._on_ice_candidate;
    }
    pub fn setOnIceCandidate(self: *RTCPeerConnectionJs, cb: ?js.Function.Global) void {
        self._on_ice_candidate = cb;
    }
    pub fn getOnIceCandidateError(self: *const RTCPeerConnectionJs) ?js.Function.Global {
        return self._on_ice_candidate_error;
    }
    pub fn setOnIceCandidateError(self: *RTCPeerConnectionJs, cb: ?js.Function.Global) void {
        self._on_ice_candidate_error = cb;
    }
    pub fn getOnSignalingStateChange(self: *const RTCPeerConnectionJs) ?js.Function.Global {
        return self._on_signaling_state_change;
    }
    pub fn setOnSignalingStateChange(self: *RTCPeerConnectionJs, cb: ?js.Function.Global) void {
        self._on_signaling_state_change = cb;
    }
    pub fn getOnIceConnectionStateChange(self: *const RTCPeerConnectionJs) ?js.Function.Global {
        return self._on_ice_connection_state_change;
    }
    pub fn setOnIceConnectionStateChange(self: *RTCPeerConnectionJs, cb: ?js.Function.Global) void {
        self._on_ice_connection_state_change = cb;
    }
    pub fn getOnIceGatheringStateChange(self: *const RTCPeerConnectionJs) ?js.Function.Global {
        return self._on_ice_gathering_state_change;
    }
    pub fn setOnIceGatheringStateChange(self: *RTCPeerConnectionJs, cb: ?js.Function.Global) void {
        self._on_ice_gathering_state_change = cb;
    }
    pub fn getOnConnectionStateChange(self: *const RTCPeerConnectionJs) ?js.Function.Global {
        return self._on_connection_state_change;
    }
    pub fn setOnConnectionStateChange(self: *RTCPeerConnectionJs, cb: ?js.Function.Global) void {
        self._on_connection_state_change = cb;
    }
    pub fn getOnDataChannel(self: *const RTCPeerConnectionJs) ?js.Function.Global {
        return self._on_data_channel;
    }
    pub fn setOnDataChannel(self: *RTCPeerConnectionJs, cb: ?js.Function.Global) void {
        self._on_data_channel = cb;
    }
    pub fn getOnTrack(self: *const RTCPeerConnectionJs) ?js.Function.Global {
        return self._on_track;
    }
    pub fn setOnTrack(self: *RTCPeerConnectionJs, cb: ?js.Function.Global) void {
        self._on_track = cb;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(RTCPeerConnectionJs);
        pub const Meta = struct {
            pub const name = "RTCPeerConnection";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const constructor = bridge.constructor(RTCPeerConnectionJs.constructor, .{ .dom_exception = true });
        pub const createOffer = bridge.function(RTCPeerConnectionJs.createOffer, .{});
        pub const createAnswer = bridge.function(RTCPeerConnectionJs.createAnswer, .{});
        pub const setLocalDescription = bridge.function(RTCPeerConnectionJs.setLocalDescription, .{});
        pub const setRemoteDescription = bridge.function(RTCPeerConnectionJs.setRemoteDescription, .{});
        pub const addIceCandidate = bridge.function(RTCPeerConnectionJs.addIceCandidate, .{});
        pub const restartIce = bridge.function(RTCPeerConnectionJs.restartIce, .{});
        pub const getConfiguration = bridge.function(RTCPeerConnectionJs.getConfiguration, .{});
        pub const setConfiguration = bridge.function(RTCPeerConnectionJs.setConfiguration, .{ .dom_exception = true });
        pub const createDataChannel = bridge.function(RTCPeerConnectionJs.createDataChannel, .{ .dom_exception = true });
        pub const getSenders = bridge.function(RTCPeerConnectionJs.getSenders, .{});
        pub const getReceivers = bridge.function(RTCPeerConnectionJs.getReceivers, .{});
        pub const getTransceivers = bridge.function(RTCPeerConnectionJs.getTransceivers, .{});
        pub const getStats = bridge.function(RTCPeerConnectionJs.getStats, .{});
        pub const close = bridge.function(RTCPeerConnectionJs.close, .{});
        pub const localDescription = bridge.accessor(RTCPeerConnectionJs.getLocalDescription, null, .{});
        pub const currentLocalDescription = bridge.accessor(RTCPeerConnectionJs.getCurrentLocalDescription, null, .{});
        pub const pendingLocalDescription = bridge.accessor(RTCPeerConnectionJs.getPendingLocalDescription, null, .{});
        pub const remoteDescription = bridge.accessor(RTCPeerConnectionJs.getRemoteDescription, null, .{});
        pub const currentRemoteDescription = bridge.accessor(RTCPeerConnectionJs.getCurrentRemoteDescription, null, .{});
        pub const pendingRemoteDescription = bridge.accessor(RTCPeerConnectionJs.getPendingRemoteDescription, null, .{});
        pub const signalingState = bridge.accessor(RTCPeerConnectionJs.getSignalingState, null, .{});
        pub const iceGatheringState = bridge.accessor(RTCPeerConnectionJs.getIceGatheringState, null, .{});
        pub const iceConnectionState = bridge.accessor(RTCPeerConnectionJs.getIceConnectionState, null, .{});
        pub const connectionState = bridge.accessor(RTCPeerConnectionJs.getConnectionState, null, .{});
        pub const canTrickleIceCandidates = bridge.accessor(RTCPeerConnectionJs.getCanTrickleIceCandidates, null, .{});
        pub const sctp = bridge.accessor(RTCPeerConnectionJs.getSctp, null, .{});
        pub const onnegotiationneeded = bridge.accessor(RTCPeerConnectionJs.getOnNegotiationNeeded, RTCPeerConnectionJs.setOnNegotiationNeeded, .{});
        pub const onicecandidate = bridge.accessor(RTCPeerConnectionJs.getOnIceCandidate, RTCPeerConnectionJs.setOnIceCandidate, .{});
        pub const onicecandidateerror = bridge.accessor(RTCPeerConnectionJs.getOnIceCandidateError, RTCPeerConnectionJs.setOnIceCandidateError, .{});
        pub const onsignalingstatechange = bridge.accessor(RTCPeerConnectionJs.getOnSignalingStateChange, RTCPeerConnectionJs.setOnSignalingStateChange, .{});
        pub const oniceconnectionstatechange = bridge.accessor(RTCPeerConnectionJs.getOnIceConnectionStateChange, RTCPeerConnectionJs.setOnIceConnectionStateChange, .{});
        pub const onicegatheringstatechange = bridge.accessor(RTCPeerConnectionJs.getOnIceGatheringStateChange, RTCPeerConnectionJs.setOnIceGatheringStateChange, .{});
        pub const onconnectionstatechange = bridge.accessor(RTCPeerConnectionJs.getOnConnectionStateChange, RTCPeerConnectionJs.setOnConnectionStateChange, .{});
        pub const ondatachannel = bridge.accessor(RTCPeerConnectionJs.getOnDataChannel, RTCPeerConnectionJs.setOnDataChannel, .{});
        pub const ontrack = bridge.accessor(RTCPeerConnectionJs.getOnTrack, RTCPeerConnectionJs.setOnTrack, .{});
    };
};

const testing = @import("../../../../testing/testing.zig");

test "WebApi: RTCPeerConnection" {
    try testing.htmlRunner("webrtc/peer_connection.html", .{});
}
