//! Transport side of one RTCPeerConnection: owns the network thread and the
//! two queues to it. Signaling state, descriptions and data channel objects
//! live in the binding layer (modules/webrtc).
//!
//! All functions are called from the JS thread. Everything is allocated with
//! the thread-safe c_allocator because the network thread shares it.

const std = @import("std");
const net = @import("../../../../../support/net.zig");

const RtcEventQueue = @import("../../../../../runtime/network/RtcEventQueue.zig");
const RtcCommandQueue = @import("../../../../../runtime/network/RtcCommandQueue.zig");
const WebRtcThread = @import("../../../../../runtime/network/WebRtcThread.zig");

const RTCPeerConnection = @This();

pub const allocator = std.heap.c_allocator;

pub const Event = RtcEventQueue.RtcEvent;
pub const EventNode = RtcEventQueue.Node;
pub const CreateChannel = RtcCommandQueue.RtcCommand.CreateChannel;

pub const Config = struct {
    /// ICE server URLs; only `stun:` servers are used.
    ice_server_urls: []const []const u8 = &.{},
    /// Whether ICE may use host interfaces and direct UDP/STUN. Browser
    /// network contexts with an HTTP proxy disable this because that proxy
    /// cannot carry UDP; silently bypassing it would disclose the direct route.
    allow_non_proxied_udp: bool = true,
};

_thread: *WebRtcThread,
_events: RtcEventQueue = .{},
_commands: RtcCommandQueue = .{},
_stun_addr: ?net.Address = null,
_gathering_started: bool = false,
_shut_down: bool = false,

pub fn create(config: Config) !*RTCPeerConnection {
    const self = try allocator.create(RTCPeerConnection);
    errdefer allocator.destroy(self);

    self.* = .{
        ._thread = undefined,
        // Resolving a STUN hostname is itself part of the direct ICE route, so
        // it is skipped when the browser network policy forbids that route.
        ._stun_addr = if (config.allow_non_proxied_udp) firstStunServer(config.ice_server_urls) else null,
    };
    self._thread = try WebRtcThread.create(allocator, &self._events, &self._commands, .{
        .allow_non_proxied_udp = config.allow_non_proxied_udp,
    });
    errdefer self._thread.destroy();
    try self._thread.spawn();
    return self;
}

pub fn destroy(self: *RTCPeerConnection) void {
    self.shutdown();
    self._thread.stop();
    self._thread.destroy();
    self._commands.deinit(allocator);
    self._events.deinit(allocator);
    allocator.destroy(self);
}

/// Asks the network thread to close the transports and exit.
pub fn shutdown(self: *RTCPeerConnection) void {
    if (self._shut_down) return;
    self.push(.close) catch return;
    self._shut_down = true;
}

pub fn localUfrag(self: *const RTCPeerConnection) []const u8 {
    return self._thread.localUfrag();
}

pub fn localPwd(self: *const RTCPeerConnection) []const u8 {
    return self._thread.localPwd();
}

pub fn fingerprint(self: *const RTCPeerConnection) []const u8 {
    return self._thread.dtlsFingerprint();
}

pub fn startGathering(self: *RTCPeerConnection) !void {
    if (self._gathering_started) return;
    try self.push(.{ .start_gathering = self._stun_addr });
    self._gathering_started = true;
}

pub fn setRemoteDescription(self: *RTCPeerConnection, sdp: []const u8, is_offer: bool) !void {
    const copy = try allocator.dupe(u8, sdp);
    errdefer allocator.free(copy);
    try self.push(.{ .set_remote_description = .{ .sdp = copy, .is_offer = is_offer } });
}

pub fn addIceCandidate(self: *RTCPeerConnection, candidate: []const u8) !void {
    const copy = try allocator.dupe(u8, candidate);
    errdefer allocator.free(copy);
    try self.push(.{ .add_ice_candidate = copy });
}

/// `options.label` and `options.protocol` are copied.
pub fn createChannel(self: *RTCPeerConnection, options: CreateChannel) !void {
    var owned = options;
    owned.label = try allocator.dupe(u8, options.label);
    errdefer allocator.free(owned.label);
    owned.protocol = try allocator.dupe(u8, options.protocol);
    errdefer allocator.free(owned.protocol);
    try self.push(.{ .create_data_channel = owned });
}

pub fn send(self: *RTCPeerConnection, id: u32, binary: bool, data: []const u8) !void {
    const copy = try allocator.dupe(u8, data);
    errdefer allocator.free(copy);
    try self.push(.{ .send_data = .{ .id = id, .binary = binary, .data = copy } });
}

pub fn closeChannel(self: *RTCPeerConnection, id: u32) !void {
    try self.push(.{ .close_channel = id });
}

/// Pending events, oldest first. The caller destroys every node.
pub fn takeEvents(self: *RTCPeerConnection) ?*EventNode {
    return self._events.takeAll();
}

fn push(self: *RTCPeerConnection, command: RtcCommandQueue.RtcCommand) !void {
    const node = try allocator.create(RtcCommandQueue.Node);
    node.* = .{ .cmd = command };
    self._commands.push(node);
    self._thread.wake();
}

fn firstStunServer(urls: []const []const u8) ?net.Address {
    for (urls) |url| {
        if (!std.mem.startsWith(u8, url, "stun:")) continue;
        var rest = url["stun:".len..];
        if (std.mem.indexOfScalar(u8, rest, '?')) |query| rest = rest[0..query];

        var host = rest;
        var port: u16 = 3478;
        if (std.mem.lastIndexOfScalar(u8, rest, ':')) |colon| {
            if (std.fmt.parseInt(u16, rest[colon + 1 ..], 10)) |parsed| {
                host = rest[0..colon];
                port = parsed;
            } else |_| {}
        }
        if (resolveStunAddress(host, port)) |addr| return addr;
    }
    return null;
}

fn resolveStunAddress(host: []const u8, port: u16) ?net.Address {
    const parsed = net.Address.parseIp(host, port) catch null;
    if (parsed) |addr| return addr;

    const c = @import("c_netdb");

    const host_z = allocator.dupeSentinel(u8, host, 0) catch return null;
    defer allocator.free(host_z);

    var port_buf: [16]u8 = undefined;
    const port_z = std.fmt.bufPrintSentinel(&port_buf, "{d}", .{port}, 0) catch return null;

    var hints: c.struct_addrinfo = std.mem.zeroes(c.struct_addrinfo);
    hints.ai_family = c.AF_INET;
    hints.ai_socktype = c.SOCK_DGRAM;

    var res: ?*c.struct_addrinfo = null;
    if (c.getaddrinfo(host_z.ptr, port_z.ptr, &hints, &res) != 0) return null;
    defer c.freeaddrinfo(res);

    var cur = res;
    while (cur) |ai| : (cur = ai.ai_next) {
        if (ai.ai_family != c.AF_INET or ai.ai_addr == null) continue;
        const sin: *std.posix.sockaddr.in = @ptrCast(@alignCast(ai.ai_addr));
        const ip: [4]u8 = @bitCast(sin.addr);
        return net.Address.initIp4(ip, port);
    }
    return null;
}

test "data channel carries messages between two loopback peers" {
    const offerer = try RTCPeerConnection.create(.{});
    defer offerer.destroy();
    const answerer = try RTCPeerConnection.create(.{});
    defer answerer.destroy();

    var offer_buf: [1024]u8 = undefined;
    var answer_buf: [1024]u8 = undefined;
    const offer = try testDescription(&offer_buf, offerer, "actpass");
    const answer = try testDescription(&answer_buf, answerer, "active");
    try answerer.setRemoteDescription(offer, true);
    try offerer.setRemoteDescription(answer, false);
    try offerer.createChannel(.{
        .id = 1,
        .label = @constCast("chat"),
        .protocol = @constCast(""),
        .ordered = true,
        .max_retransmits = null,
        .max_packet_life_time = null,
        .negotiated_stream_id = null,
    });

    var sent = false;
    var waited: usize = 0;
    while (waited < 1000) : (waited += 1) {
        var node = offerer.takeEvents();
        while (node) |current| {
            node = current.next;
            defer current.destroy(allocator);
            if (current.event == .channel_open) {
                try offerer.send(1, false, "hello");
                sent = true;
            }
        }
        node = answerer.takeEvents();
        var received = false;
        while (node) |current| {
            node = current.next;
            defer current.destroy(allocator);
            if (current.event == .channel_data) {
                try std.testing.expectEqualStrings("hello", current.event.channel_data.data);
                received = true;
            }
        }
        if (received) return std.testing.expect(sent);
        std.Io.sleep(@import("../../../../../support/io.zig").get(), .fromMilliseconds(10), .awake) catch {};
    }
    return error.DataChannelNeverDelivered;
}

/// A description pointing at the peer's loopback socket.
fn testDescription(buf: []u8, peer: *const RTCPeerConnection, setup: []const u8) ![]const u8 {
    return std.fmt.bufPrint(buf, "v=0\r\n" ++
        "m=application 9 UDP/DTLS/SCTP webrtc-datachannel\r\n" ++
        "a=ice-ufrag:{s}\r\n" ++
        "a=ice-pwd:{s}\r\n" ++
        "a=fingerprint:sha-256 {s}\r\n" ++
        "a=setup:{s}\r\n" ++
        "a=sctp-port:5000\r\n" ++
        "a=candidate:1 1 udp 100 127.0.0.1 {d} typ host\r\n", .{
        peer.localUfrag(),
        peer.localPwd(),
        peer.fingerprint(),
        setup,
        peer._thread._ice._sock_port,
    });
}
