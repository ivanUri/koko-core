//! RTCDataChannel (W3C WebRTC §6). The network thread owns the SCTP stream;
//! this object holds the script visible state and is updated from its events.

const std = @import("std");

const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const Event = @import("../event/Event.zig");
const EventTarget = @import("../event/EventTarget.zig");
const MessageEvent = @import("../event/MessageEvent.zig");
const Blob = @import("../fileapi/Blob.zig");
const Transport = @import("../net/rtc/RTCPeerConnection.zig");
const transports = @import("transports.zig");
const String = @import("../../../../support/string.zig").String;

const RTCDataChannel = @This();

pub const ReadyState = enum { connecting, open, closing, closed };
const BinaryType = enum { arraybuffer, blob };

_proto: *EventTarget,
_frame: *Frame,
_transport: *Transport,
/// Identifies the channel to the network thread.
_channel_id: u32,

_label: []const u8,
_protocol: []const u8,
_ordered: bool = true,
_max_retransmits: ?u16 = null,
_max_packet_life_time: ?u16 = null,
_negotiated: bool = false,
_stream_id: ?u16 = null,

_ready_state: ReadyState = .connecting,
_buffered_amount: u64 = 0,
_buffered_amount_low_threshold: u64 = 0,
_binary_type: BinaryType = .arraybuffer,

_on_open: ?js.Function.Global = null,
_on_message: ?js.Function.Global = null,
_on_buffered_amount_low: ?js.Function.Global = null,
_on_error: ?js.Function.Global = null,
_on_closing: ?js.Function.Global = null,
_on_close: ?js.Function.Global = null,

/// Accepts a string, a Blob or a BufferSource.
pub fn send(self: *RTCDataChannel, data: js.Value) !void {
    if (self._ready_state != .open) return error.InvalidStateError;

    var binary = true;
    const bytes: []const u8 = blk: {
        if (data.isObject()) {
            if (data.toZig(*Blob)) |blob| break :blk blob._slice else |_| {}
        }
        if (data.isArrayBuffer() or data.isArrayBufferView() or data.isTypedArray()) {
            break :blk try data.toStringSmart();
        }
        binary = false;
        break :blk try data.toStringSliceWithAlloc(self._frame.call_arena);
    };

    if (bytes.len > 262144) return error.TypeError;
    try self._transport.send(self._channel_id, binary, bytes);
    self._buffered_amount += bytes.len;
}

pub fn close(self: *RTCDataChannel) !void {
    if (self._ready_state == .closing or self._ready_state == .closed) return;
    try self._transport.closeChannel(self._channel_id);
    self._ready_state = .closing;
}

// Transitions driven by the network thread.

pub fn onOpen(self: *RTCDataChannel, stream_id: u16) !void {
    self._stream_id = stream_id;
    if (self._ready_state != .connecting) return;
    self._ready_state = .open;
    try self.fire("open", self._on_open);
}

pub fn onData(self: *RTCDataChannel, binary: bool, data: []const u8) !void {
    if (self._ready_state != .open) return;
    const page = self._frame._page;
    const payload: MessageEvent.Data = if (!binary) .{ .string = data } else switch (self._binary_type) {
        .arraybuffer => .{ .arraybuffer = .{ .values = data } },
        .blob => blk: {
            const blob = try Blob.initFromBytes(data, "", false, page);
            blob.acquireRef();
            break :blk .{ .blob = blob };
        },
    };
    const event = try MessageEvent.initTrusted(comptime .wrap("message"), .{ .data = payload }, page);
    try self._frame._event_manager.dispatchDirect(self._proto, event.asEvent(), self._on_message, .{ .context = "RTCDataChannel message" });
}

pub fn onSent(self: *RTCDataChannel, len: u32) !void {
    const before = self._buffered_amount;
    self._buffered_amount -|= len;
    if (before > self._buffered_amount_low_threshold and self._buffered_amount <= self._buffered_amount_low_threshold) {
        try self.fire("bufferedamountlow", self._on_buffered_amount_low);
    }
}

pub fn onClosed(self: *RTCDataChannel) !void {
    if (self._ready_state == .closed) return;
    // A close we did not start announces itself first.
    if (self._ready_state != .closing) {
        self._ready_state = .closing;
        try self.fire("closing", self._on_closing);
    }
    self._ready_state = .closed;
    try self.fire("close", self._on_close);
}

/// The whole connection closed: no events (spec "close the connection").
pub fn abandon(self: *RTCDataChannel) void {
    self._ready_state = .closed;
}

fn fire(self: *RTCDataChannel, name: []const u8, handler: ?js.Function.Global) !void {
    try transports.fire(self._proto, self._frame, name, handler);
}

pub fn getLabel(self: *const RTCDataChannel) []const u8 {
    return self._label;
}
pub fn getProtocol(self: *const RTCDataChannel) []const u8 {
    return self._protocol;
}
pub fn getOrdered(self: *const RTCDataChannel) bool {
    return self._ordered;
}
pub fn getMaxRetransmits(self: *const RTCDataChannel) ?u16 {
    return self._max_retransmits;
}
pub fn getMaxPacketLifeTime(self: *const RTCDataChannel) ?u16 {
    return self._max_packet_life_time;
}
pub fn getNegotiated(self: *const RTCDataChannel) bool {
    return self._negotiated;
}
pub fn getId(self: *const RTCDataChannel) ?u16 {
    return self._stream_id;
}
pub fn getReadyState(self: *const RTCDataChannel) []const u8 {
    return @tagName(self._ready_state);
}
pub fn getBufferedAmount(self: *const RTCDataChannel) f64 {
    return @floatFromInt(self._buffered_amount);
}
pub fn getBufferedAmountLowThreshold(self: *const RTCDataChannel) f64 {
    return @floatFromInt(self._buffered_amount_low_threshold);
}
pub fn setBufferedAmountLowThreshold(self: *RTCDataChannel, value: u32) void {
    self._buffered_amount_low_threshold = value;
}
pub fn getBinaryType(self: *const RTCDataChannel) []const u8 {
    return @tagName(self._binary_type);
}
pub fn setBinaryType(self: *RTCDataChannel, value: []const u8) void {
    self._binary_type = std.meta.stringToEnum(BinaryType, value) orelse return;
}

pub fn getOnOpen(self: *const RTCDataChannel) ?js.Function.Global {
    return self._on_open;
}
pub fn setOnOpen(self: *RTCDataChannel, cb: ?js.Function.Global) void {
    self._on_open = cb;
}
pub fn getOnMessage(self: *const RTCDataChannel) ?js.Function.Global {
    return self._on_message;
}
pub fn setOnMessage(self: *RTCDataChannel, cb: ?js.Function.Global) void {
    self._on_message = cb;
}
pub fn getOnBufferedAmountLow(self: *const RTCDataChannel) ?js.Function.Global {
    return self._on_buffered_amount_low;
}
pub fn setOnBufferedAmountLow(self: *RTCDataChannel, cb: ?js.Function.Global) void {
    self._on_buffered_amount_low = cb;
}
pub fn getOnError(self: *const RTCDataChannel) ?js.Function.Global {
    return self._on_error;
}
pub fn setOnError(self: *RTCDataChannel, cb: ?js.Function.Global) void {
    self._on_error = cb;
}
pub fn getOnClosing(self: *const RTCDataChannel) ?js.Function.Global {
    return self._on_closing;
}
pub fn setOnClosing(self: *RTCDataChannel, cb: ?js.Function.Global) void {
    self._on_closing = cb;
}
pub fn getOnClose(self: *const RTCDataChannel) ?js.Function.Global {
    return self._on_close;
}
pub fn setOnClose(self: *RTCDataChannel, cb: ?js.Function.Global) void {
    self._on_close = cb;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(RTCDataChannel);
    pub const Meta = struct {
        pub const name = "RTCDataChannel";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };
    pub const label = bridge.accessor(RTCDataChannel.getLabel, null, .{});
    pub const protocol = bridge.accessor(RTCDataChannel.getProtocol, null, .{});
    pub const ordered = bridge.accessor(RTCDataChannel.getOrdered, null, .{});
    pub const maxRetransmits = bridge.accessor(RTCDataChannel.getMaxRetransmits, null, .{});
    pub const maxPacketLifeTime = bridge.accessor(RTCDataChannel.getMaxPacketLifeTime, null, .{});
    pub const negotiated = bridge.accessor(RTCDataChannel.getNegotiated, null, .{});
    pub const id = bridge.accessor(RTCDataChannel.getId, null, .{});
    pub const readyState = bridge.accessor(RTCDataChannel.getReadyState, null, .{});
    pub const bufferedAmount = bridge.accessor(RTCDataChannel.getBufferedAmount, null, .{});
    pub const bufferedAmountLowThreshold = bridge.accessor(RTCDataChannel.getBufferedAmountLowThreshold, RTCDataChannel.setBufferedAmountLowThreshold, .{});
    pub const binaryType = bridge.accessor(RTCDataChannel.getBinaryType, RTCDataChannel.setBinaryType, .{});
    pub const send = bridge.function(RTCDataChannel.send, .{ .dom_exception = true });
    pub const close = bridge.function(RTCDataChannel.close, .{});
    pub const onopen = bridge.accessor(RTCDataChannel.getOnOpen, RTCDataChannel.setOnOpen, .{});
    pub const onmessage = bridge.accessor(RTCDataChannel.getOnMessage, RTCDataChannel.setOnMessage, .{});
    pub const onbufferedamountlow = bridge.accessor(RTCDataChannel.getOnBufferedAmountLow, RTCDataChannel.setOnBufferedAmountLow, .{});
    pub const onerror = bridge.accessor(RTCDataChannel.getOnError, RTCDataChannel.setOnError, .{});
    pub const onclosing = bridge.accessor(RTCDataChannel.getOnClosing, RTCDataChannel.setOnClosing, .{});
    pub const onclose = bridge.accessor(RTCDataChannel.getOnClose, RTCDataChannel.setOnClose, .{});
};
