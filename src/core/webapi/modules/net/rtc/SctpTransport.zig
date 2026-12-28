//! SCTP transport over DTLS — RFC 8261 / RFC 8831, using usrsctp.
//!
//! usrsctp may invoke its callbacks from its own timer thread, so the
//! callbacks never touch DTLS or the socket. They only append to two
//! mutex-protected lists which the owning WebRtcThread drains:
//!   - `takeOutbound`: SCTP packets to encrypt and send
//!   - `takeInbound`: received messages and association notifications

const std = @import("std");
const Allocator = std.mem.Allocator;

const log = @import("../../../../../support/log.zig");
const sync = @import("../../../../../support/sync.zig");

const usrsctp = @import("c_usrsctp");

const SctpTransport = @This();

extern fn free(?*anyopaque) void;

pub const PPID_CONTROL: u32 = 50;
pub const PPID_STRING: u32 = 51;
pub const PPID_BINARY: u32 = 53;
pub const PPID_STRING_EMPTY: u32 = 56;
pub const PPID_BINARY_EMPTY: u32 = 57;

/// Largest message this endpoint advertises and accepts.
pub const MAX_MESSAGE_SIZE: usize = 262144;

/// Keeps one SCTP packet, plus DTLS/UDP/IP overhead, under common path MTUs.
const MAX_SEGMENT: u32 = 1150;

pub const Inbound = union(enum) {
    message: Message,
    /// The association is established.
    connected,
    /// The association was lost or could not be established.
    closed,
    /// The peer reset its outgoing stream: the data channel is closing.
    stream_reset: u16,

    pub const Message = struct { stream_id: u16, ppid: u32, data: []u8 };

    pub fn deinit(self: Inbound, alloc: Allocator) void {
        if (self == .message) alloc.free(self.message.data);
    }
};

_alloc: Allocator,
_sock: ?*usrsctp.struct_socket = null,
_mutex: sync.Mutex = .{},
_inbound: std.ArrayList(Inbound) = .empty,
_outbound: std.ArrayList([]u8) = .empty,
/// Reassembly of a message delivered in several parts.
_partial: std.ArrayList(u8) = .empty,

const InitState = enum(u8) { uninitialized, initializing, ready };
var init_state: std.atomic.Value(InitState) = .init(.uninitialized);

/// The usrsctp stack is process wide and stays alive for the process: tearing
/// it down is unsafe while any other connection may still hold a socket.
fn globalInit() void {
    while (true) {
        switch (init_state.load(.acquire)) {
            .ready => return,
            .initializing => std.atomic.spinLoopHint(),
            .uninitialized => {
                if (init_state.cmpxchgStrong(.uninitialized, .initializing, .acq_rel, .acquire) != null) continue;
                usrsctp.usrsctp_init(0, sendCb, null);
                _ = usrsctp.usrsctp_sysctl_set_sctp_blackhole(2);
                _ = usrsctp.usrsctp_sysctl_set_sctp_no_csum_on_loopback(0);
                init_state.store(.ready, .release);
                return;
            },
        }
    }
}

/// Creates the association and starts connecting. Both DTLS peers call this;
/// SCTP resolves the simultaneous open (RFC 8831 §6.2).
pub fn create(alloc: Allocator, local_port: u16, remote_port: u16) !*SctpTransport {
    globalInit();

    const self = try alloc.create(SctpTransport);
    self.* = .{ ._alloc = alloc };
    usrsctp.usrsctp_register_address(self);
    errdefer self.destroy();

    const sock = usrsctp.usrsctp_socket(
        usrsctp.AF_CONN,
        usrsctp.SOCK_STREAM,
        usrsctp.IPPROTO_SCTP,
        recvCb,
        null,
        0,
        self,
    ) orelse return error.SctpSocketFailed;
    self._sock = sock;

    if (usrsctp.usrsctp_set_non_blocking(sock, 1) < 0) return error.SctpSocketFailed;

    // Abort on close, so no retransmission timer can reach a destroyed owner.
    var linger: usrsctp.struct_linger = .{ .l_onoff = 1, .l_linger = 0 };
    _ = usrsctp.usrsctp_setsockopt(sock, usrsctp.SOL_SOCKET, usrsctp.SO_LINGER, &linger, @sizeOf(usrsctp.struct_linger));

    var on: c_int = 1;
    _ = usrsctp.usrsctp_setsockopt(sock, usrsctp.IPPROTO_SCTP, usrsctp.SCTP_NODELAY, &on, @sizeOf(c_int));

    var send_buffer: c_int = 4 * 1024 * 1024;
    _ = usrsctp.usrsctp_setsockopt(sock, usrsctp.SOL_SOCKET, usrsctp.SO_SNDBUF, &send_buffer, @sizeOf(c_int));

    var segment: usrsctp.struct_sctp_assoc_value = .{ .assoc_id = usrsctp.SCTP_FUTURE_ASSOC, .assoc_value = MAX_SEGMENT };
    _ = usrsctp.usrsctp_setsockopt(sock, usrsctp.IPPROTO_SCTP, usrsctp.SCTP_MAXSEG, &segment, @sizeOf(usrsctp.struct_sctp_assoc_value));

    for ([_]u16{ usrsctp.SCTP_ASSOC_CHANGE, usrsctp.SCTP_STREAM_RESET_EVENT }) |kind| {
        var event: usrsctp.struct_sctp_event = std.mem.zeroes(usrsctp.struct_sctp_event);
        event.se_assoc_id = usrsctp.SCTP_ALL_ASSOC;
        event.se_on = 1;
        event.se_type = kind;
        _ = usrsctp.usrsctp_setsockopt(sock, usrsctp.IPPROTO_SCTP, usrsctp.SCTP_EVENT, &event, @sizeOf(usrsctp.struct_sctp_event));
    }

    var reset: usrsctp.struct_sctp_assoc_value = .{
        .assoc_id = usrsctp.SCTP_ALL_ASSOC,
        .assoc_value = usrsctp.SCTP_ENABLE_RESET_STREAM_REQ,
    };
    _ = usrsctp.usrsctp_setsockopt(sock, usrsctp.IPPROTO_SCTP, usrsctp.SCTP_ENABLE_STREAM_RESET, &reset, @sizeOf(usrsctp.struct_sctp_assoc_value));

    var local = connAddr(self, local_port);
    if (usrsctp.usrsctp_bind(sock, @ptrCast(&local), @sizeOf(usrsctp.struct_sockaddr_conn)) < 0) {
        return error.SctpBindFailed;
    }

    var remote = connAddr(self, remote_port);
    const rc = usrsctp.usrsctp_connect(sock, @ptrCast(&remote), @sizeOf(usrsctp.struct_sockaddr_conn));
    if (rc < 0 and std.c.errno(rc) != .INPROGRESS) return error.SctpConnectFailed;

    return self;
}

fn connAddr(self: *SctpTransport, port: u16) usrsctp.struct_sockaddr_conn {
    var addr: usrsctp.struct_sockaddr_conn = std.mem.zeroes(usrsctp.struct_sockaddr_conn);
    addr.sconn_family = usrsctp.AF_CONN;
    addr.sconn_port = std.mem.nativeToBig(u16, port);
    addr.sconn_addr = self;
    return addr;
}

/// Closes the association. The abort packet it produces stays in the outbound
/// list, so the caller can still send it before `destroy`.
pub fn close(self: *SctpTransport) void {
    const sock = self._sock orelse return;
    self._sock = null;
    usrsctp.usrsctp_close(sock);
}

pub fn destroy(self: *SctpTransport) void {
    self.close();
    usrsctp.usrsctp_deregister_address(self);
    for (self._inbound.items) |item| item.deinit(self._alloc);
    self._inbound.deinit(self._alloc);
    for (self._outbound.items) |packet| self._alloc.free(packet);
    self._outbound.deinit(self._alloc);
    self._partial.deinit(self._alloc);
    self._alloc.destroy(self);
}

/// Feed decrypted SCTP bytes (from DTLS) into usrsctp.
pub fn injectIncoming(self: *SctpTransport, data: []const u8) void {
    usrsctp.usrsctp_conninput(self, data.ptr, @intCast(data.len), 0);
}

pub const Reliability = struct {
    ordered: bool = true,
    max_retransmits: ?u16 = null,
    max_packet_life_time: ?u16 = null,
};

/// Returns error.WouldBlock when the send buffer is full; retry later.
pub fn send(self: *SctpTransport, stream_id: u16, ppid: u32, reliability: Reliability, data: []const u8) !void {
    const sock = self._sock orelse return error.SctpNotConnected;

    var spa: usrsctp.struct_sctp_sendv_spa = std.mem.zeroes(usrsctp.struct_sctp_sendv_spa);
    spa.sendv_flags = usrsctp.SCTP_SEND_SNDINFO_VALID;
    spa.sendv_sndinfo.snd_sid = stream_id;
    spa.sendv_sndinfo.snd_ppid = std.mem.nativeToBig(u32, ppid);
    spa.sendv_sndinfo.snd_flags = usrsctp.SCTP_EOR;
    if (!reliability.ordered) spa.sendv_sndinfo.snd_flags |= usrsctp.SCTP_UNORDERED;

    if (reliability.max_retransmits) |limit| {
        spa.sendv_flags |= usrsctp.SCTP_SEND_PRINFO_VALID;
        spa.sendv_prinfo = .{ .pr_policy = usrsctp.SCTP_PR_SCTP_RTX, .pr_value = limit };
    } else if (reliability.max_packet_life_time) |limit| {
        spa.sendv_flags |= usrsctp.SCTP_SEND_PRINFO_VALID;
        spa.sendv_prinfo = .{ .pr_policy = usrsctp.SCTP_PR_SCTP_TTL, .pr_value = limit };
    }

    const rc = usrsctp.usrsctp_sendv(
        sock,
        data.ptr,
        @intCast(data.len),
        null,
        0,
        &spa,
        @sizeOf(usrsctp.struct_sctp_sendv_spa),
        usrsctp.SCTP_SENDV_SPA,
        0,
    );
    if (rc < 0) {
        return switch (std.c.errno(rc)) {
            .AGAIN => error.WouldBlock,
            else => error.SctpSendFailed,
        };
    }
}

/// Resets our outgoing stream, which closes the data channel (RFC 8831 §6.7).
pub fn resetStream(self: *SctpTransport, stream_id: u16) void {
    const sock = self._sock orelse return;
    const ResetStreams = extern struct {
        srs_assoc_id: usrsctp.sctp_assoc_t,
        srs_flags: u16,
        srs_number_streams: u16,
        srs_stream_list: [1]u16,
    };
    var reset: ResetStreams = .{
        .srs_assoc_id = usrsctp.SCTP_ALL_ASSOC,
        .srs_flags = usrsctp.SCTP_STREAM_RESET_OUTGOING,
        .srs_number_streams = 1,
        .srs_stream_list = .{stream_id},
    };
    _ = usrsctp.usrsctp_setsockopt(sock, usrsctp.IPPROTO_SCTP, usrsctp.SCTP_RESET_STREAMS, &reset, @sizeOf(ResetStreams));
}

/// The caller owns the returned list and every packet in it.
pub fn takeOutbound(self: *SctpTransport) std.ArrayList([]u8) {
    self._mutex.lock();
    defer self._mutex.unlock();
    const list = self._outbound;
    self._outbound = .empty;
    return list;
}

/// The caller owns the returned list and every item in it.
pub fn takeInbound(self: *SctpTransport) std.ArrayList(Inbound) {
    self._mutex.lock();
    defer self._mutex.unlock();
    const list = self._inbound;
    self._inbound = .empty;
    return list;
}

fn pushInbound(self: *SctpTransport, item: Inbound) void {
    self._mutex.lock();
    defer self._mutex.unlock();
    self._inbound.append(self._alloc, item) catch item.deinit(self._alloc);
}

fn sendCb(addr: ?*anyopaque, buf: ?*anyopaque, length: usize, _: u8, _: u8) callconv(.c) c_int {
    const self: *SctpTransport = @ptrCast(@alignCast(addr orelse return -1));
    const data: [*]const u8 = @ptrCast(buf orelse return -1);

    const packet = self._alloc.dupe(u8, data[0..length]) catch return -1;
    self._mutex.lock();
    defer self._mutex.unlock();
    self._outbound.append(self._alloc, packet) catch {
        self._alloc.free(packet);
        return -1;
    };
    return 0;
}

fn recvCb(
    _: ?*usrsctp.struct_socket,
    _: usrsctp.union_sctp_sockstore,
    buf: ?*anyopaque,
    length: usize,
    rcvinfo: usrsctp.struct_sctp_rcvinfo,
    flags: c_int,
    ulp_info: ?*anyopaque,
) callconv(.c) c_int {
    const self: *SctpTransport = @ptrCast(@alignCast(ulp_info orelse return 1));
    const raw: [*]const u8 = @ptrCast(buf orelse return 1);
    // usrsctp hands ownership of the buffer to the application.
    defer free(buf);
    const data = raw[0..length];

    if (flags & usrsctp.MSG_NOTIFICATION != 0) {
        self.handleNotification(data);
        return 1;
    }

    if (self._partial.items.len + data.len > MAX_MESSAGE_SIZE) {
        log.warn(.webrtc, "SCTP message too large", .{ .len = data.len });
        self._partial.clearRetainingCapacity();
        return 1;
    }
    self._partial.appendSlice(self._alloc, data) catch return 1;
    if (flags & usrsctp.MSG_EOR == 0) return 1;

    const owned = self._partial.toOwnedSlice(self._alloc) catch return 1;
    self.pushInbound(.{ .message = .{
        .stream_id = rcvinfo.rcv_sid,
        .ppid = std.mem.bigToNative(u32, rcvinfo.rcv_ppid),
        .data = owned,
    } });
    return 1;
}

/// Notification layouts from RFC 6458 §6.1, read by offset.
fn handleNotification(self: *SctpTransport, data: []const u8) void {
    if (data.len < 8) return;
    const native = @import("builtin").cpu.arch.endian();
    const kind = std.mem.readInt(u16, data[0..2], native);

    if (kind == usrsctp.SCTP_ASSOC_CHANGE) {
        if (data.len < 10) return;
        const state = std.mem.readInt(u16, data[8..10], native);
        if (state == usrsctp.SCTP_COMM_UP) {
            self.pushInbound(.connected);
        } else if (state == usrsctp.SCTP_COMM_LOST or state == usrsctp.SCTP_SHUTDOWN_COMP or state == usrsctp.SCTP_CANT_STR_ASSOC) {
            self.pushInbound(.closed);
        }
    } else if (kind == usrsctp.SCTP_STREAM_RESET_EVENT) {
        const flags = std.mem.readInt(u16, data[2..4], native);
        if (flags & usrsctp.SCTP_STREAM_RESET_INCOMING_SSN == 0) return;
        var pos: usize = 12;
        while (pos + 2 <= data.len) : (pos += 2) {
            self.pushInbound(.{ .stream_reset = std.mem.readInt(u16, data[pos..][0..2], native) });
        }
    }
}
