//! WebRTC network thread — owns all network I/O for one RTCPeerConnection.
//!
//! The thread polls one UDP socket (ICE), runs DTLS over it and SCTP over
//! DTLS. It takes commands from RtcCommandQueue and reports through
//! RtcEventQueue. Everything below `_thread` is touched only by this thread
//! after `spawn`.

const std = @import("std");
const net = @import("../../support/net.zig");
const posix = @import("../../support/posix.zig");
const runtime_io = @import("../../support/io.zig");
const datetime = @import("../../support/datetime.zig");
const Allocator = std.mem.Allocator;

const log = @import("../../support/log.zig");
const RtcEventQueue = @import("RtcEventQueue.zig");
const RtcCommandQueue = @import("RtcCommandQueue.zig");
const IceAgent = @import("../../core/webapi/modules/net/rtc/IceAgent.zig");
const DtlsTransport = @import("../../core/webapi/modules/net/rtc/DtlsTransport.zig");
const SctpTransport = @import("../../core/webapi/modules/net/rtc/SctpTransport.zig");
const SdpParser = @import("../../core/webapi/modules/net/rtc/SdpParser.zig");

const WebRtcThread = @This();

/// RFC 8832 message types.
const DCEP_ACK: u8 = 0x02;
const DCEP_OPEN: u8 = 0x03;

/// Channels opened by the peer are numbered apart from locally created ones.
const REMOTE_ID_BASE: u32 = 0x8000_0000;

pub const Config = struct {
    sctp_local_port: u16 = 5000,
    allow_non_proxied_udp: bool = true,
};

const Channel = struct {
    id: u32,
    stream_id: ?u16 = null,
    label: []u8,
    protocol: []u8,
    reliability: SctpTransport.Reliability,
    negotiated: bool,
    opened: bool = false,
    closing: bool = false,

    fn deinit(self: Channel, alloc: Allocator) void {
        alloc.free(self.label);
        alloc.free(self.protocol);
    }
};

const Outgoing = struct { id: u32, binary: bool, data: []u8 };

_alloc: Allocator,
_config: Config,

_event_queue: *RtcEventQueue,
_cmd_queue: *RtcCommandQueue,

_ice: IceAgent,
_dtls: DtlsTransport,
_sctp: ?*SctpTransport = null,
_sctp_up: bool = false,
_sctp_remote_port: u16 = 5000,

_peer_sockaddr: posix.sockaddr.storage,
_peer_sockaddr_len: posix.socklen_t = 0,

_local_ufrag: [8]u8,
_local_pwd: [24]u8,

_channels: std.ArrayList(Channel) = .empty,
/// Messages accepted from script and not yet handed to SCTP, in send order.
_outgoing: std.ArrayList(Outgoing) = .empty,
_next_remote_id: u32 = REMOTE_ID_BASE,

_reported_dtls: DtlsTransport.State = .new,

_thread: ?std.Thread = null,
_stop: std.atomic.Value(bool) = .init(false),

/// Write end is used by the JS thread to interrupt poll().
_wake_r: posix.fd_t,
_wake_w: posix.fd_t,

pub fn create(alloc: Allocator, event_queue: *RtcEventQueue, cmd_queue: *RtcCommandQueue, config: Config) !*WebRtcThread {
    const self = try alloc.create(WebRtcThread);
    errdefer alloc.destroy(self);

    var ufrag: [8]u8 = undefined;
    var pwd: [24]u8 = undefined;
    genIceCredentials(&ufrag, &pwd);

    const pipe_fds = try posix.pipe2(.{ .NONBLOCK = true, .CLOEXEC = true });
    errdefer {
        posix.close(pipe_fds[0]);
        posix.close(pipe_fds[1]);
    }

    var ice = try IceAgent.init(alloc, event_queue, ufrag, pwd, .controlling, config.allow_non_proxied_udp);
    errdefer ice.deinit();

    // The certificate exists from the start so offers can carry its fingerprint.
    const dtls = try DtlsTransport.init();

    self.* = .{
        ._alloc = alloc,
        ._config = config,
        ._event_queue = event_queue,
        ._cmd_queue = cmd_queue,
        ._ice = ice,
        ._dtls = dtls,
        ._peer_sockaddr = std.mem.zeroes(posix.sockaddr.storage),
        ._local_ufrag = ufrag,
        ._local_pwd = pwd,
        ._wake_r = pipe_fds[0],
        ._wake_w = pipe_fds[1],
    };

    return self;
}

/// Call after `stop`, or if the thread was never spawned.
pub fn destroy(self: *WebRtcThread) void {
    if (self._sctp) |s| s.destroy();
    self._dtls.deinit();
    self._ice.deinit();
    for (self._channels.items) |channel| channel.deinit(self._alloc);
    self._channels.deinit(self._alloc);
    for (self._outgoing.items) |message| self._alloc.free(message.data);
    self._outgoing.deinit(self._alloc);
    posix.close(self._wake_r);
    posix.close(self._wake_w);
    self._alloc.destroy(self);
}

pub fn localUfrag(self: *const WebRtcThread) []const u8 {
    return &self._local_ufrag;
}

pub fn localPwd(self: *const WebRtcThread) []const u8 {
    return &self._local_pwd;
}

pub fn dtlsFingerprint(self: *const WebRtcThread) []const u8 {
    return self._dtls.fingerprint();
}

pub fn spawn(self: *WebRtcThread) !void {
    self._thread = try std.Thread.spawn(.{}, run, .{self});
}

pub fn stop(self: *WebRtcThread) void {
    const thread = self._thread orelse return;
    self._stop.store(true, .release);
    self.wake();
    thread.join();
    self._thread = null;
}

pub fn wake(self: *WebRtcThread) void {
    const byte: [1]u8 = .{1};
    _ = posix.write(self._wake_w, &byte) catch {};
}

fn run(self: *WebRtcThread) void {
    const ice_fd = self._ice.fd();
    var last_tick_ms: u64 = 0;

    while (!self._stop.load(.acquire)) {
        var fds = [2]posix.pollfd{
            .{ .fd = self._wake_r, .events = posix.POLL.IN, .revents = 0 },
            .{ .fd = ice_fd, .events = posix.POLL.IN, .revents = 0 },
        };

        _ = posix.poll(&fds, 20) catch |err| {
            log.warn(.webrtc, "poll failed", .{ .err = err });
            continue;
        };

        const now_ms = datetime.milliTimestamp(.monotonic);

        if (fds[0].revents & posix.POLL.IN != 0) {
            var tmp: [64]u8 = undefined;
            _ = posix.read(self._wake_r, &tmp) catch {};
        }

        self.drainCommands();

        if (fds[1].revents & posix.POLL.IN != 0) {
            self.drainUdp(now_ms) catch |err| {
                log.warn(.webrtc, "UDP drain error", .{ .err = err });
            };
        }

        if (now_ms -| last_tick_ms >= 20) {
            last_tick_ms = now_ms;
            self.tick(now_ms) catch |err| {
                log.warn(.webrtc, "tick error", .{ .err = err });
            };
        }

        self.pumpSctp() catch |err| {
            log.warn(.webrtc, "SCTP pump error", .{ .err = err });
        };
    }

    // Tell the peer we are leaving: SCTP abort, then DTLS close_notify.
    if (self._sctp) |sctp| {
        sctp.close();
        self.flushSctp(sctp);
    }
    self._dtls.close();
    if (self._peer_sockaddr_len != 0) {
        self._dtls.flush(ice_fd, @ptrCast(&self._peer_sockaddr), self._peer_sockaddr_len);
    }
}

fn drainUdp(self: *WebRtcThread, now_ms: u64) !void {
    var buf: [65536]u8 = undefined;

    while (true) {
        var from: posix.sockaddr.storage = undefined;
        var from_len: posix.socklen_t = @sizeOf(posix.sockaddr.storage);
        const n = posix.recvfrom(self._ice.fd(), &buf, 0, @ptrCast(&from), &from_len) catch |err| {
            if (err != error.WouldBlock) log.warn(.webrtc, "recvfrom failed", .{ .err = err });
            return;
        };
        if (n == 0) return;
        const data = buf[0..n];
        const from_addr = net.Address.initPosix(@ptrCast(@alignCast(&from)));

        if (self._ice.handleIncoming(data, from_addr, now_ms) catch false) {
            try self.startDtls();
            continue;
        }

        // DTLS is only accepted once ICE has selected where the peer is.
        if (self._peer_sockaddr_len == 0) continue;
        const consumed = try self._dtls.injectIncoming(data, self._ice.fd(), @ptrCast(&self._peer_sockaddr), self._peer_sockaddr_len);
        if (!consumed) continue;

        var plain: [65536]u8 = undefined;
        while (true) {
            const len = self._dtls.recv(&plain);
            if (len == 0) break;
            try self.ensureSctp();
            if (self._sctp) |sctp| sctp.injectIncoming(plain[0..len]);
        }
    }
}

fn startDtls(self: *WebRtcThread) !void {
    if (self._peer_sockaddr_len == 0) {
        const remote = self._ice.selectedRemote() orelse return;
        const len = remote.getOsSockLen();
        @memcpy(std.mem.asBytes(&self._peer_sockaddr)[0..len], std.mem.asBytes(&remote.any)[0..len]);
        self._peer_sockaddr_len = len;
    }
    if (self._dtls._role != .client) return;
    try self._dtls.startHandshake(self._ice.fd(), @ptrCast(&self._peer_sockaddr), self._peer_sockaddr_len);
}

fn tick(self: *WebRtcThread, now_ms: u64) !void {
    try self._ice.tick(now_ms);
    if (self._peer_sockaddr_len != 0) {
        try self._dtls.handleTimeout(self._ice.fd(), @ptrCast(&self._peer_sockaddr), self._peer_sockaddr_len);
    }
    // Records the peer address on both sides; only the client sends first.
    if (self._ice.selectedRemote() != null) {
        if (self._peer_sockaddr_len == 0 or self._dtls._role == .client) try self.startDtls();
    }
}

fn ensureSctp(self: *WebRtcThread) !void {
    if (self._sctp != null or self._dtls._state != .connected) return;
    self._sctp = try SctpTransport.create(self._alloc, self._config.sctp_local_port, self._sctp_remote_port);
    try self.emit(.{ .sctp_state = .connecting });
}

/// Moves everything between DTLS, usrsctp and the JS thread.
fn pumpSctp(self: *WebRtcThread) !void {
    if (self._dtls._state != self._reported_dtls) {
        self._reported_dtls = self._dtls._state;
        try self.emit(.{ .dtls_state = switch (self._reported_dtls) {
            .new => .new,
            .connecting => .connecting,
            .connected => .connected,
            .failed => .failed,
            .closed => .closed,
        } });
    }

    try self.ensureSctp();
    const sctp = self._sctp orelse return;

    var inbound = sctp.takeInbound();
    defer {
        for (inbound.items) |item| item.deinit(self._alloc);
        inbound.deinit(self._alloc);
    }
    for (inbound.items) |item| switch (item) {
        .connected => {
            self._sctp_up = true;
            try self.emit(.{ .sctp_state = .connected });
            for (self._channels.items) |*channel| try self.openChannel(channel);
        },
        .closed => {
            self._sctp_up = false;
            try self.emit(.{ .sctp_state = .closed });
            while (self._channels.items.len > 0) try self.removeChannel(self._channels.items.len - 1);
        },
        .stream_reset => |stream_id| {
            const index = self.indexByStream(stream_id) orelse continue;
            // Answer with our own reset unless we started the close.
            if (!self._channels.items[index].closing) sctp.resetStream(stream_id);
            try self.removeChannel(index);
        },
        .message => |message| try self.handleMessage(message),
    };

    try self.flushOutgoing();
    self.flushSctp(sctp);
}

fn flushSctp(self: *WebRtcThread, sctp: *SctpTransport) void {
    var packets = sctp.takeOutbound();
    defer {
        for (packets.items) |packet| self._alloc.free(packet);
        packets.deinit(self._alloc);
    }
    if (self._peer_sockaddr_len == 0 or self._dtls._state != .connected) return;
    for (packets.items) |packet| {
        self._dtls.send(packet, self._ice.fd(), @ptrCast(&self._peer_sockaddr), self._peer_sockaddr_len) catch |err| {
            log.warn(.webrtc, "SCTP DTLS send failed", .{ .err = err });
            return;
        };
    }
}

fn flushOutgoing(self: *WebRtcThread) !void {
    const sctp = self._sctp orelse return;
    var done: usize = 0;
    defer {
        const items = self._outgoing.items;
        std.mem.copyForwards(Outgoing, items[0 .. items.len - done], items[done..]);
        self._outgoing.shrinkRetainingCapacity(items.len - done);
    }

    for (self._outgoing.items) |message| {
        if (self.indexById(message.id)) |index| {
            const channel = self._channels.items[index];
            if (!channel.opened) break;
            const empty = message.data.len == 0;
            const ppid = if (message.binary)
                (if (empty) SctpTransport.PPID_BINARY_EMPTY else SctpTransport.PPID_BINARY)
            else
                (if (empty) SctpTransport.PPID_STRING_EMPTY else SctpTransport.PPID_STRING);
            // SCTP cannot carry a zero length message; the PPID marks it empty.
            sctp.send(channel.stream_id.?, ppid, channel.reliability, if (empty) "\x00" else message.data) catch |err| switch (err) {
                error.WouldBlock => break,
                else => log.warn(.webrtc, "data channel send failed", .{ .err = err }),
            };
            try self.emit(.{ .channel_sent = .{ .id = message.id, .len = @intCast(message.data.len) } });
        }
        self._alloc.free(message.data);
        done += 1;
    }
}

fn handleMessage(self: *WebRtcThread, message: SctpTransport.Inbound.Message) !void {
    if (message.ppid == SctpTransport.PPID_CONTROL) return self.handleControl(message.stream_id, message.data);

    const index = self.indexByStream(message.stream_id) orelse return;
    const binary = message.ppid == SctpTransport.PPID_BINARY or message.ppid == SctpTransport.PPID_BINARY_EMPTY;
    const empty = message.ppid == SctpTransport.PPID_STRING_EMPTY or message.ppid == SctpTransport.PPID_BINARY_EMPTY;
    const data = try self._alloc.dupe(u8, if (empty) "" else message.data);
    errdefer self._alloc.free(data);
    try self.emit(.{ .channel_data = .{ .id = self._channels.items[index].id, .binary = binary, .data = data } });
}

fn handleControl(self: *WebRtcThread, stream_id: u16, data: []const u8) !void {
    const sctp = self._sctp orelse return;
    if (data.len < 1) return;

    if (data[0] == DCEP_ACK) {
        const index = self.indexByStream(stream_id) orelse return;
        const channel = &self._channels.items[index];
        if (channel.opened) return;
        channel.opened = true;
        return self.emit(.{ .channel_open = .{ .id = channel.id, .stream_id = stream_id } });
    }

    if (data[0] != DCEP_OPEN or data.len < 12 or self.indexByStream(stream_id) != null) return;
    const channel_type = data[1];
    const parameter = std.mem.readInt(u32, data[4..8], .big);
    const label_len: usize = std.mem.readInt(u16, data[8..10], .big);
    const protocol_len: usize = std.mem.readInt(u16, data[10..12], .big);
    if (12 + label_len + protocol_len > data.len) return;
    const label = data[12..][0..label_len];
    const protocol = data[12 + label_len ..][0..protocol_len];

    const reliability: SctpTransport.Reliability = .{
        .ordered = channel_type & 0x80 == 0,
        .max_retransmits = if (channel_type & 0x7f == 0x01) std.math.lossyCast(u16, parameter) else null,
        .max_packet_life_time = if (channel_type & 0x7f == 0x02) std.math.lossyCast(u16, parameter) else null,
    };

    const id = self._next_remote_id;
    self._next_remote_id += 1;
    try self.appendChannel(.{
        .id = id,
        .stream_id = stream_id,
        .label = try self._alloc.dupe(u8, label),
        .protocol = try self._alloc.dupe(u8, protocol),
        .reliability = reliability,
        .negotiated = false,
        .opened = true,
    });
    sctp.send(stream_id, SctpTransport.PPID_CONTROL, .{}, &.{DCEP_ACK}) catch |err| {
        log.warn(.webrtc, "DCEP ACK failed", .{ .err = err });
    };

    const event_label = try self._alloc.dupe(u8, label);
    errdefer self._alloc.free(event_label);
    const event_protocol = try self._alloc.dupe(u8, protocol);
    errdefer self._alloc.free(event_protocol);
    try self.emit(.{ .channel_remote = .{
        .id = id,
        .stream_id = stream_id,
        .label = event_label,
        .protocol = event_protocol,
        .ordered = reliability.ordered,
        .max_retransmits = reliability.max_retransmits,
        .max_packet_life_time = reliability.max_packet_life_time,
    } });
}

fn appendChannel(self: *WebRtcThread, channel: Channel) !void {
    self._channels.append(self._alloc, channel) catch |err| {
        channel.deinit(self._alloc);
        return err;
    };
}

/// Sends DATA_CHANNEL_OPEN, or opens a negotiated channel at once.
fn openChannel(self: *WebRtcThread, channel: *Channel) !void {
    const sctp = self._sctp orelse return;
    if (!self._sctp_up or channel.opened) return;

    if (channel.stream_id == null) {
        // RFC 8832 §6: the DTLS client takes even streams, the server odd.
        var stream_id: u16 = if (self._dtls._role == .client) 0 else 1;
        while (self.indexByStream(stream_id) != null) stream_id += 2;
        channel.stream_id = stream_id;
    }

    if (channel.negotiated) {
        channel.opened = true;
        return self.emit(.{ .channel_open = .{ .id = channel.id, .stream_id = channel.stream_id.? } });
    }

    const size = 12 + channel.label.len + channel.protocol.len;
    const message = try self._alloc.alloc(u8, size);
    defer self._alloc.free(message);
    const reliability = channel.reliability;
    var channel_type: u8 = if (reliability.max_retransmits != null) 0x01 else if (reliability.max_packet_life_time != null) 0x02 else 0x00;
    if (!reliability.ordered) channel_type |= 0x80;
    message[0] = DCEP_OPEN;
    message[1] = channel_type;
    std.mem.writeInt(u16, message[2..4], 0, .big);
    std.mem.writeInt(u32, message[4..8], reliability.max_retransmits orelse reliability.max_packet_life_time orelse 0, .big);
    std.mem.writeInt(u16, message[8..10], @intCast(channel.label.len), .big);
    std.mem.writeInt(u16, message[10..12], @intCast(channel.protocol.len), .big);
    @memcpy(message[12..][0..channel.label.len], channel.label);
    @memcpy(message[12 + channel.label.len ..], channel.protocol);

    sctp.send(channel.stream_id.?, SctpTransport.PPID_CONTROL, .{}, message) catch |err| {
        log.warn(.webrtc, "DCEP OPEN failed", .{ .err = err });
    };
}

fn removeChannel(self: *WebRtcThread, index: usize) !void {
    const channel = self._channels.orderedRemove(index);
    defer channel.deinit(self._alloc);
    try self.emit(.{ .channel_closed = channel.id });
}

fn indexById(self: *const WebRtcThread, id: u32) ?usize {
    for (self._channels.items, 0..) |channel, i| {
        if (channel.id == id) return i;
    }
    return null;
}

fn indexByStream(self: *const WebRtcThread, stream_id: u16) ?usize {
    for (self._channels.items, 0..) |channel, i| {
        if (channel.stream_id == stream_id) return i;
    }
    return null;
}

fn emit(self: *WebRtcThread, event: RtcEventQueue.RtcEvent) !void {
    const node = try self._alloc.create(RtcEventQueue.Node);
    node.* = .{ .event = event };
    self._event_queue.push(node);
}

fn drainCommands(self: *WebRtcThread) void {
    var node = self._cmd_queue.takeAll();
    while (node) |n| {
        node = n.next;
        defer self._alloc.destroy(n);
        self.handleCommand(n.cmd) catch |err| {
            log.warn(.webrtc, "command failed", .{ .err = err });
        };
    }
}

/// Takes ownership of the command payload.
fn handleCommand(self: *WebRtcThread, cmd: RtcCommandQueue.RtcCommand) !void {
    switch (cmd) {
        .start_gathering => |stun_addr| try self._ice.startGathering(stun_addr),

        .set_remote_description => |remote| {
            defer self._alloc.free(remote.sdp);
            try self.applyRemoteDescription(remote.sdp, remote.is_offer);
        },

        .add_ice_candidate => |text| {
            defer self._alloc.free(text);
            var line: []const u8 = std.mem.trim(u8, text, " \t\r\n");
            if (std.mem.startsWith(u8, line, "a=")) line = line[2..];
            if (std.mem.startsWith(u8, line, "candidate:")) line = line["candidate:".len..];
            const parsed = SdpParser.parseCandidate(line) orelse return;
            const candidate = parsedCandidateToIce(parsed) orelse return;
            try self._ice.addRemoteCandidate(candidate);
        },

        .create_data_channel => |info| {
            try self.appendChannel(.{
                .id = info.id,
                .stream_id = info.negotiated_stream_id,
                .label = info.label,
                .protocol = info.protocol,
                .reliability = .{
                    .ordered = info.ordered,
                    .max_retransmits = info.max_retransmits,
                    .max_packet_life_time = info.max_packet_life_time,
                },
                .negotiated = info.negotiated_stream_id != null,
            });
            try self.openChannel(&self._channels.items[self._channels.items.len - 1]);
        },

        .send_data => |message| {
            self._outgoing.append(self._alloc, .{ .id = message.id, .binary = message.binary, .data = message.data }) catch |err| {
                self._alloc.free(message.data);
                return err;
            };
        },

        .close_channel => |id| {
            const index = self.indexById(id) orelse return;
            const channel = &self._channels.items[index];
            // Queued messages are sent before the stream is reset.
            try self.flushOutgoing();
            if (self._sctp_up and channel.stream_id != null) {
                channel.closing = true;
                self._sctp.?.resetStream(channel.stream_id.?);
            } else {
                try self.removeChannel(index);
            }
        },

        .close => self._stop.store(true, .release),
    }
}

fn applyRemoteDescription(self: *WebRtcThread, sdp: []const u8, is_offer: bool) !void {
    const parsed = try SdpParser.parse(sdp);

    self._ice.setRole(if (is_offer) .controlled else .controlling);
    // Answering an offer we take the active (client) side unless the offerer
    // insists on it; receiving an answer we take the side it left open.
    const role: DtlsTransport.Role = if (is_offer)
        (if (parsed.setup == .active) .server else .client)
    else
        (if (parsed.setup == .passive) .client else .server);
    self._dtls.setRole(role);
    self._dtls.setRemoteFingerprint(parsed.fingerprint_hash, parsed.fingerprint_value);
    self._sctp_remote_port = parsed.sctp_port;
    self._ice.setRemoteCredentials(parsed.ice_ufrag, parsed.ice_pwd);

    for (parsed.candidates[0..parsed.candidate_count]) |pc| {
        const candidate = parsedCandidateToIce(pc) orelse continue;
        try self._ice.addRemoteCandidate(candidate);
    }
}

fn parsedCandidateToIce(pc: SdpParser.ParsedCandidate) ?IceAgent.Candidate {
    // Only UDP candidates are usable.
    if (!std.ascii.eqlIgnoreCase(pc.transport, "UDP")) return null;

    const addr = net.Address.parseIp(pc.address, pc.port) catch return null;

    const typ = std.meta.stringToEnum(IceAgent.CandidateType, pc.typ) orelse return null;

    var foundation: [32]u8 = std.mem.zeroes([32]u8);
    const fl = @min(pc.foundation.len, 32);
    @memcpy(foundation[0..fl], pc.foundation[0..fl]);

    const related_addr: ?net.Address = if (pc.related_address) |ra|
        net.Address.parseIp(ra, pc.related_port orelse 0) catch null
    else
        null;

    return .{
        .foundation = foundation,
        .foundation_len = @intCast(fl),
        .component = pc.component,
        .priority = pc.priority,
        .addr = addr,
        .typ = typ,
        .related_addr = related_addr,
    };
}

fn genIceCredentials(ufrag: *[8]u8, pwd: *[24]u8) void {
    const chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789+/";
    runtime_io.get().random(ufrag);
    runtime_io.get().random(pwd);
    for (ufrag) |*b| b.* = chars[b.* % chars.len];
    for (pwd) |*b| b.* = chars[b.* % chars.len];
}
