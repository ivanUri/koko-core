//! Network thread -> JS thread events for one RTCPeerConnection.
//!
//! Lock-free multi-producer / single-consumer list. `takeAll` returns the
//! pending nodes oldest-first. A node owns the slices in its payload.

const std = @import("std");
const Allocator = std.mem.Allocator;

pub const RtcEvent = union(enum) {
    /// A local ICE candidate was gathered.
    ice_candidate: IceCandidateEvent,
    /// ICE gathering finished (end-of-candidates).
    ice_gathering_complete,
    ice_connection_state: IceConnectionState,
    dtls_state: DtlsState,
    sctp_state: SctpState,
    /// A locally created channel finished its DCEP handshake (or is negotiated).
    channel_open: struct { id: u32, stream_id: u16 },
    /// The remote peer opened a channel.
    channel_remote: RemoteChannel,
    channel_data: struct { id: u32, binary: bool, data: []u8 },
    /// `len` bytes of user data left the send queue.
    channel_sent: struct { id: u32, len: u32 },
    channel_closed: u32,

    pub const IceCandidateEvent = struct {
        foundation: [32]u8,
        foundation_len: u8,
        component: u8,
        protocol: Protocol,
        priority: u32,
        address: [64]u8,
        address_len: u8,
        port: u16,
        typ: CandidateType,
        /// For srflx/prflx: the base (local) address.
        related_address: [64]u8,
        related_address_len: u8,
        related_port: u16,

        pub const Protocol = enum { udp, tcp };
        pub const CandidateType = enum { host, srflx, prflx, relay };
    };

    pub const RemoteChannel = struct {
        id: u32,
        stream_id: u16,
        label: []u8,
        protocol: []u8,
        ordered: bool,
        max_retransmits: ?u16,
        max_packet_life_time: ?u16,
    };

    pub const IceConnectionState = enum { new, checking, connected, completed, failed, disconnected, closed };
    pub const DtlsState = enum { new, connecting, connected, closed, failed };
    pub const SctpState = enum { connecting, connected, closed };

    pub fn deinit(self: RtcEvent, alloc: Allocator) void {
        switch (self) {
            .channel_remote => |c| {
                alloc.free(c.label);
                alloc.free(c.protocol);
            },
            .channel_data => |d| alloc.free(d.data),
            else => {},
        }
    }
};

pub const Node = struct {
    next: ?*Node = null,
    event: RtcEvent,

    pub fn destroy(self: *Node, alloc: Allocator) void {
        self.event.deinit(alloc);
        alloc.destroy(self);
    }
};

const RtcEventQueue = @This();

_head: std.atomic.Value(?*Node) = .init(null),

pub fn init() RtcEventQueue {
    return .{};
}

pub fn push(self: *RtcEventQueue, node: *Node) void {
    var old = self._head.load(.monotonic);
    while (true) {
        node.next = old;
        old = self._head.cmpxchgWeak(old, node, .release, .monotonic) orelse return;
    }
}

/// Takes every pending node, oldest first.
pub fn takeAll(self: *RtcEventQueue) ?*Node {
    var node = self._head.swap(null, .acquire);
    var reversed: ?*Node = null;
    while (node) |n| {
        node = n.next;
        n.next = reversed;
        reversed = n;
    }
    return reversed;
}

pub fn deinit(self: *RtcEventQueue, alloc: Allocator) void {
    var node = self.takeAll();
    while (node) |n| {
        node = n.next;
        n.destroy(alloc);
    }
}
