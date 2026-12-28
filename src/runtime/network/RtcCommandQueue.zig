//! JS thread -> network thread commands for one RTCPeerConnection.
//!
//! Lock-free list; `takeAll` returns commands in the order they were pushed,
//! which data channel messages depend on. A node owns the slices in its payload.

const std = @import("std");
const net = @import("../../support/net.zig");
const Allocator = std.mem.Allocator;

pub const RtcCommand = union(enum) {
    /// Begin ICE gathering after setLocalDescription.
    start_gathering: ?net.Address,
    /// Apply the remote description; `is_offer` selects the local ICE/DTLS role.
    set_remote_description: struct { sdp: []u8, is_offer: bool },
    add_ice_candidate: []u8,
    create_data_channel: CreateChannel,
    send_data: struct { id: u32, binary: bool, data: []u8 },
    close_channel: u32,
    close,

    pub const CreateChannel = struct {
        id: u32,
        label: []u8,
        protocol: []u8,
        ordered: bool,
        max_retransmits: ?u16,
        max_packet_life_time: ?u16,
        /// Set for negotiated channels: the application chose the stream id.
        negotiated_stream_id: ?u16,
    };

    pub fn deinit(self: RtcCommand, alloc: Allocator) void {
        switch (self) {
            .set_remote_description => |d| alloc.free(d.sdp),
            .add_ice_candidate => |c| alloc.free(c),
            .create_data_channel => |c| {
                alloc.free(c.label);
                alloc.free(c.protocol);
            },
            .send_data => |d| alloc.free(d.data),
            else => {},
        }
    }
};

pub const Node = struct {
    next: ?*Node = null,
    cmd: RtcCommand,
};

const RtcCommandQueue = @This();

_head: std.atomic.Value(?*Node) = .init(null),

pub fn init() RtcCommandQueue {
    return .{};
}

pub fn push(self: *RtcCommandQueue, node: *Node) void {
    var old = self._head.load(.monotonic);
    while (true) {
        node.next = old;
        old = self._head.cmpxchgWeak(old, node, .release, .monotonic) orelse return;
    }
}

/// Takes every pending node, oldest first.
pub fn takeAll(self: *RtcCommandQueue) ?*Node {
    var node = self._head.swap(null, .acquire);
    var reversed: ?*Node = null;
    while (node) |n| {
        node = n.next;
        n.next = reversed;
        reversed = n;
    }
    return reversed;
}

pub fn deinit(self: *RtcCommandQueue, alloc: Allocator) void {
    var node = self.takeAll();
    while (node) |n| {
        node = n.next;
        n.cmd.deinit(alloc);
        alloc.destroy(n);
    }
}
