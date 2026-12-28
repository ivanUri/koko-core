//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public License
// along with this program.  If not, see <https://www.gnu.org/licenses/>.

const std = @import("std");
const RC = @import("../../../../support/rc.zig").RC;

const http = @import("../../../../runtime/network/http.zig");
const WebSocketClient = @import("../../../../runtime/network/WebSocketClient.zig");

const js = @import("../../../js/js.zig");
const Blob = @import("../fileapi/Blob.zig");
const URL = @import("../../../browser/URL.zig");

const Page = @import("../../../browser/Page.zig");
const Frame = @import("../../../browser/Frame.zig");
const HttpClient = @import("../../../browser/HttpClient.zig");

const Event = @import("../event/Event.zig");
const EventTarget = @import("../event/EventTarget.zig");
const CloseEvent = @import("../event/CloseEvent.zig");
const MessageEvent = @import("../event/MessageEvent.zig");

const log = @import("../../../../support/log.zig");
const datetime = @import("../../../../support/datetime.zig");
const Execution = js.Execution;
const Allocator = std.mem.Allocator;
const IS_DEBUG = @import("builtin").optimize == .debug;

const WebSocket = @This();

const close_timeout_ms = 30 * std.time.ms_per_s;

_rc: RC(u8) = .{},
/// The window or worker that created the socket; events are dispatched there.
_exec: *const Execution,
/// The document that owns the connection (a worker's parent document).
_frame: *Frame,
_page: *Page,
_proto: *EventTarget,
_arena: Allocator,

// Connection state
_ready_state: ReadyState = .connecting,
_url: [:0]const u8 = "",
_binary_type: BinaryType = .blob,

_client: ?WebSocketClient,
_http_client: *HttpClient,
_poll_node: std.DoublyLinkedList.Node = .{},
/// `pollNative` may reenter navigation teardown; defer `cleanup` until poll ends.
_poll_depth: u32 = 0,
_kill_pending: bool = false,

// buffered outgoing messages
_send_queue: std.ArrayList(Message) = .empty,
_send_offset: usize = 0,

// What this side puts in its close frame.
_close_code: u16 = 1005,
_close_reason: []const u8 = "",

// What the peer's close frame said; drives the close event.
_close_received: bool = false,
_received_code: u16 = 1005,
_received_reason: []const u8 = "",

/// Set while CLOSING so that a silent peer cannot keep the socket forever.
_close_deadline_ms: u64 = 0,
/// close() during CONNECTING fails the connection on the next poll.
_abandoned: bool = false,
/// Bytes passed to send() after closing started; they stay in bufferedAmount.
_discarded_bytes: u64 = 0,

// negotiated protocol
_protocol: []const u8 = "",

// Event handlers
_on_open: ?js.Function.Temp = null,
_on_message: ?js.Function.Temp = null,
_on_error: ?js.Function.Temp = null,
_on_close: ?js.Function.Temp = null,

pub const ReadyState = enum(u8) {
    connecting = 0,
    open = 1,
    closing = 2,
    closed = 3,
};

pub const BinaryType = enum {
    blob,
    arraybuffer,
};

/// Resolve + normalize per WebSockets Standard §4.1 (http→ws, https→wss, reject fragment/non-ws).
/// WebSocket URLs always use UTF-8 percent-encoding (not the document encoding).
fn normalizeWebSocketUrl(allocator: Allocator, base: [:0]const u8, url: []const u8) ![:0]const u8 {
    if (std.mem.indexOfScalar(u8, url, '#') != null) {
        return error.SyntaxError;
    }
    const resolved = URL.resolve(allocator, base, url, .{ .always_dupe = true, .encoding = "UTF-8" }) catch |err| {
        if (err == error.TypeError) return error.SyntaxError;
        return err;
    };
    const protocol = URL.getProtocol(resolved);
    if (std.ascii.eqlIgnoreCase(protocol, "http:") or std.ascii.eqlIgnoreCase(protocol, "https:")) {
        const ws_scheme: []const u8 = if (std.ascii.eqlIgnoreCase(protocol, "http:")) "ws" else "wss";
        return URL.setProtocol(resolved, ws_scheme, allocator);
    }
    if (std.ascii.eqlIgnoreCase(protocol, "ws:") or std.ascii.eqlIgnoreCase(protocol, "wss:")) {
        return resolved;
    }
    return error.SyntaxError;
}

pub fn init(url: []const u8, protocols_: ?js.Value, exec: *const Execution) !*WebSocket {
    const arena = try exec.getArena(.medium, "WebSocket");
    errdefer exec.releaseArena(arena);

    const protocols = try parseProtocols(arena, protocols_);
    const resolved_url = try normalizeWebSocketUrl(arena, exec.base(), url);

    const frame: *Frame = switch (exec.context.global) {
        .frame => |f| f,
        .worker => |w| w._worker._frame,
    };
    const page = exec.context.page;
    const http_client = &page.session.browser.http_client;
    const origin = try frame.requestOrigin();
    // Mixed content: a secure document may only open wss: (loopback excepted).
    if (std.mem.startsWith(u8, origin, "https://") and isInsecureRemote(resolved_url)) return error.SecurityError;

    const client = try WebSocketClient.create(arena, resolved_url, origin, protocols);

    const self = try exec._factory.eventTargetWithAllocator(arena, WebSocket{
        ._exec = exec,
        ._frame = frame,
        ._page = page,
        ._client = client,
        ._arena = arena,
        ._proto = undefined,
        ._url = resolved_url,
        ._http_client = http_client,
    });

    http_client.trackNativeWebSocket(self);

    if (comptime IS_DEBUG) {
        log.info(.websocket, "connecting", .{ .url = url });
    }

    self.acquireRef();
    return self;
}

fn isInsecureRemote(url: []const u8) bool {
    if (!std.mem.startsWith(u8, url, "ws://")) return false;
    const rest = url["ws://".len..];
    var authority = rest[0 .. std.mem.indexOfAny(u8, rest, "/?#") orelse rest.len];
    if (std.mem.lastIndexOfScalar(u8, authority, '@')) |at| authority = authority[at + 1 ..];
    if (std.mem.startsWith(u8, authority, "[::1]")) return false;
    const host = authority[0 .. std.mem.indexOfScalar(u8, authority, ':') orelse authority.len];
    if (std.mem.eql(u8, host, "localhost") or std.mem.endsWith(u8, host, ".localhost")) return false;
    const loopback_v4 = std.mem.startsWith(u8, host, "127.") and
        std.mem.indexOfNone(u8, host, "0123456789.") == null;
    return !loopback_v4;
}

test "mixed content applies only to remote ws: targets" {
    try std.testing.expect(isInsecureRemote("ws://example.test/a"));
    try std.testing.expect(isInsecureRemote("ws://127.example.test/"));
    try std.testing.expect(!isInsecureRemote("wss://example.test/"));
    try std.testing.expect(!isInsecureRemote("ws://localhost:9/"));
    try std.testing.expect(!isInsecureRemote("ws://127.0.0.1:9584/"));
    try std.testing.expect(!isInsecureRemote("ws://[::1]/"));
}

/// The argument is a string or a sequence of strings.
fn parseProtocols(arena: Allocator, value_: ?js.Value) ![]const []const u8 {
    const value = value_ orelse return &.{};
    if (value.isUndefined()) return &.{};

    var list: std.ArrayList([]const u8) = .empty;
    if (value.isArray()) {
        const array = value.toArray();
        for (0..array.len()) |i| {
            const entry = try array.get(@intCast(i));
            try list.append(arena, try entry.toStringSliceWithAlloc(arena));
        }
    } else {
        try list.append(arena, try value.toStringSliceWithAlloc(arena));
    }

    for (list.items, 0..) |protocol, i| {
        if (!isValidProtocol(protocol)) return error.SyntaxError;
        for (list.items[i + 1 ..]) |other| {
            if (std.ascii.eqlIgnoreCase(protocol, other)) return error.SyntaxError;
        }
    }
    return list.items;
}

pub fn deinit(self: *WebSocket, page: *Page) void {
    self.cleanup();

    if (self._on_open) |func| {
        func.release();
    }
    if (self._on_message) |func| {
        func.release();
    }
    if (self._on_error) |func| {
        func.release();
    }
    if (self._on_close) |func| {
        func.release();
    }

    self.releaseQueued();

    page.releaseArena(self._arena);
}

pub fn releaseRef(self: *WebSocket, page: *Page) void {
    self._rc.release(self, page);
}

pub fn acquireRef(self: *WebSocket) void {
    self._rc.acquire();
}

fn asEventTarget(self: *WebSocket) *EventTarget {
    return self._proto;
}

pub fn pollDepth(self: *const WebSocket) u32 {
    return self._poll_depth;
}

pub fn kill(self: *WebSocket) void {
    self._ready_state = .closed;
    self.finishDeferredCleanup();
}

fn finishDeferredCleanup(self: *WebSocket) void {
    if (self._poll_depth > 0) {
        self._kill_pending = true;
        return;
    }
    if (self._kill_pending) self._kill_pending = false;
    self.cleanup();
}

pub fn disconnected(self: *WebSocket, err_: ?anyerror) void {
    if (self._ready_state == .closed) return self.finishDeferredCleanup();

    // Clean means the peer completed the closing handshake.
    const was_clean = self._close_received;
    self._ready_state = .closed;

    if (err_) |err| {
        log.warn(.websocket, "disconnected", .{ .err = err, .url = self._url });
    } else {
        log.info(.websocket, "disconnected", .{ .url = self._url, .reason = "closed" });
    }

    defer self.finishDeferredCleanup();

    // Teardown / navigated-away: update state only — no DOM events (XHR pattern).
    if (!self._exec.canEnterJs(.allow_draining)) return;

    const code = if (was_clean) self._received_code else 1006;
    const reason = if (was_clean) self._received_reason else "";

    if (!was_clean) {
        self.dispatchErrorEvent() catch |err| {
            log.err(.websocket, "error event dispatch failed", .{ .err = err });
        };
    }

    self.dispatchCloseEvent(code, reason, was_clean) catch |err| {
        log.err(.websocket, "close event dispatch failed", .{ .err = err });
    };
}

fn cleanup(self: *WebSocket) void {
    if (self._client) |*client| {
        self._http_client.untrackNativeWebSocket(self);
        client.deinit();
        self._client = null;
        self.releaseQueued();
        self.releaseRef(self._page);
    }
}

fn releaseQueued(self: *WebSocket) void {
    for (self._send_queue.items) |msg| msg.deinit(self._page);
    self._send_queue.clearRetainingCapacity();
}

fn applyHandshakeSetCookies(self: *WebSocket, set_cookies: []const []const u8) void {
    const jar = &self._page.session.cookie_jar;
    for (set_cookies) |set_cookie| {
        jar.populateFromResponse(self._url, set_cookie, self._frame.topLevelUrl()) catch |err| {
            log.warn(.websocket, "handshake Set-Cookie ignored", .{ .raw = set_cookie, .err = err });
        };
    }
}

fn getHandshakeCookieHeader(self: *WebSocket) !?[]const u8 {
    var buf = std.Io.Writer.Allocating.init(self._arena);
    try self._page.session.cookie_jar.forRequest(self._url, &buf.writer, .{
        .is_http = true,
        .origin_url = self._frame.url,
        .top_level_url = self._frame.topLevelUrl(),
        .is_navigation = false,
    });
    if (buf.written().len == 0) return null;
    return try self._arena.dupe(u8, buf.written());
}

/// Promotes to OPEN and fires the open event.
fn dispatchOpenIfReady(
    self: *WebSocket,
    client: *const WebSocketClient,
    protocol: ?[]const u8,
    set_cookies: []const []const u8,
) !bool {
    if (self._ready_state != .connecting or client.state != .open) return false;

    self.applyHandshakeSetCookies(set_cookies);

    self._ready_state = .open;
    self._protocol = protocol orelse client.negotiated_protocol;
    log.info(.websocket, "connected", .{ .url = self._url });
    if (self._exec.canEnterJs(.allow_draining)) {
        self.dispatchOpenEvent() catch |err| {
            log.err(.websocket, "open event fail", .{ .err = err });
        };
    }
    try self.flushSendQueue();
    return true;
}

/// Called from HttpClient.tick to drive the native socket.
pub fn pollNative(self: *WebSocket) !bool {
    // Bump before any frame deref so `destroyPage` defers while this poll is on-stack.
    self._poll_depth += 1;
    defer {
        self._poll_depth -= 1;
        if (self._poll_depth == 0 and self._kill_pending) self.finishDeferredCleanup();
    }

    if (self.ownerGone()) {
        self.kill();
        return true;
    }
    if (self._ready_state == .closed) return false;

    if (self._abandoned) {
        self.disconnected(error.ConnectionAborted);
        return true;
    }
    if (self._ready_state == .closing and self._close_deadline_ms != 0 and
        datetime.milliTimestamp(.monotonic) >= self._close_deadline_ms)
    {
        self.disconnected(null);
        return true;
    }

    const client = &(self._client orelse return false);

    if (client.state == .connecting) {
        const cookie_header = try self.getHandshakeCookieHeader();
        const ca_pem: ?[]const u8 = if (self._http_client.network.ca_blob) |ca|
            @as([*]const u8, @ptrCast(ca.data))[0..ca.len]
        else
            null;
        client.start(self._url, .{
            .ip_filter = self._http_client.network.ip_filter,
            .tls_verify = self._http_client.tls_verify,
            .cookie_header = cookie_header,
            .proxy = self._http_client.currentProxy(),
            .user_agent = self._http_client.getUserAgent(),
            .ca_pem = ca_pem,
        });
        if (client.state == .closed) {
            self.disconnected(error.ConnectionRefused);
            return true;
        }
        return false;
    }

    const result = client.poll() catch |err| {
        self.disconnected(err);
        return true;
    };

    switch (result) {
        .idle => {
            try self.flushSendQueue();
            return false;
        },
        .open => |info| {
            if (self._ready_state == .connecting) {
                if (try self.dispatchOpenIfReady(client, info.protocol, client.takeSetCookies())) return true;
                if (self._client == null or self._kill_pending) return true;
            }
            try self.flushSendQueue();
            return true;
        },
        .message => |msg| {
            defer if (msg.owned) self._arena.free(msg.data);
            try self.handleIncomingFrame(msg.frame_type, msg.data);
            if (self._client == null or self._kill_pending) return true;
            try self.flushSendQueue();
            return true;
        },
        .closed => {
            self.disconnected(null);
            return true;
        },
    }
}

fn ownerGone(self: *const WebSocket) bool {
    const frame = self._frame;
    if (frame._realm_state == .dead or frame._realm_state == .draining or frame.isGoingAway()) return true;
    return switch (self._exec.context.global) {
        .frame => false,
        .worker => |w| w._closed or w._worker._terminated,
    };
}

fn startClosing(self: *WebSocket) !void {
    self._ready_state = .closing;
    self._close_deadline_ms = datetime.milliTimestamp(.monotonic) + close_timeout_ms;
    try self.queueMessage(.close);
}

fn handleIncomingFrame(self: *WebSocket, frame_type: WebSocketClient.FrameType, data: []const u8) !void {
    switch (frame_type) {
        .text, .binary => {
            // Data that arrives after close() is not delivered.
            if (self._ready_state != .open) return;
            if (frame_type == .text and !std.unicode.utf8ValidateSlice(data)) {
                return self.disconnected(error.InvalidUtf8);
            }
            const ws_type: http.WsFrameType = if (frame_type == .text) .text else .binary;
            try self.dispatchMessageEvent(data, ws_type);
        },
        .close => {
            self._close_received = true;
            self._received_code = if (data.len >= 2) @as(u16, data[0]) << 8 | data[1] else 1005;
            self._received_reason = if (data.len > 2) try self._arena.dupe(u8, data[2..]) else "";

            if (self._ready_state == .closing) {
                // Our close frame must be on the wire before the socket goes.
                try self.flushSendQueue();
                self.disconnected(null);
            } else {
                // Echo, then wait for the server to drop the connection.
                self._close_code = self._received_code;
                self._close_reason = self._received_reason;
                try self.startClosing();
            }
        },
        .ping => {
            if (self._client) |*client| {
                try client.queueFrame(.pong, data);
            }
        },
        .pong, .cont => {},
    }
}

fn flushSendQueue(self: *WebSocket) !void {
    const client = &(self._client orelse return);
    if (self._ready_state != .open and self._ready_state != .closing) return;

    while (self._send_queue.items.len > 0) {
        const msg = self._send_queue.items[0];
        switch (msg) {
            .close => {
                const code = self._close_code;
                const reason = self._close_reason;
                if (code == 1005) {
                    try client.queueFrame(.close, reason);
                } else {
                    const reason_len: usize = @min(reason.len, 123);
                    var payload: [125]u8 = undefined;
                    payload[0] = @intCast((code >> 8) & 0xFF);
                    payload[1] = @intCast(code & 0xFF);
                    if (reason_len > 0) {
                        @memcpy(payload[2..][0..reason_len], reason[0..reason_len]);
                    }
                    try client.queueFrame(.close, payload[0 .. 2 + reason_len]);
                }
                _ = self._send_queue.orderedRemove(0);
            },
            .text => |content| {
                try client.queueFrame(.text, content.data);
                const removed = self._send_queue.orderedRemove(0);
                removed.deinit(self._page);
                self._send_offset = 0;
            },
            .binary => |content| {
                try client.queueFrame(.binary, content.data);
                const removed = self._send_queue.orderedRemove(0);
                removed.deinit(self._page);
                self._send_offset = 0;
            },
        }
    }
}

fn queueMessage(self: *WebSocket, msg: Message) !void {
    try self._send_queue.append(self._arena, msg);
}

fn isValidProtocol(protocol: []const u8) bool {
    if (protocol.len == 0) return false;
    for (protocol) |c| {
        if (c <= 31 or c >= 127) return false;
        switch (c) {
            '(', ')', '<', '>', '@', ',', ';', ':', '\\', '"', '/', '[', ']', '?', '=', '{', '}', ' ', '\t' => return false,
            else => {},
        }
    }
    return true;
}

/// Accepts a Blob, a BufferSource, or anything else converted to a string.
pub fn send(self: *WebSocket, data: js.Value) !void {
    if (self._ready_state == .connecting) {
        return error.InvalidStateError;
    }

    var binary = true;
    const bytes: []const u8 = blk: {
        if (data.isObject()) {
            if (data.toZig(*Blob)) |blob| break :blk blob._slice else |_| {}
        }
        if (data.isArrayBuffer() or data.isArrayBufferView() or data.isTypedArray()) {
            break :blk try data.toStringSmart();
        }
        binary = false;
        break :blk try data.toStringSliceWithAlloc(self._exec.call_arena);
    };

    if (self._ready_state != .open) {
        self._discarded_bytes +|= bytes.len;
        return;
    }

    const arena = try self._exec.getArena(@as(usize, @max(bytes.len, 1)), "WebSocket.message");
    errdefer self._exec.releaseArena(arena);
    const content = Message.Content{ .arena = arena, .data = try arena.dupe(u8, bytes) };
    try self.queueMessage(if (binary) .{ .binary = content } else .{ .text = content });
}

pub fn close(self: *WebSocket, code_: ?u16, reason_: ?[]const u8) !void {
    if (code_) |code| {
        if (code != 1000 and (code < 3000 or code > 4999)) {
            return error.InvalidAccessError;
        }
    }

    const reason = reason_ orelse "";
    if (reason.len > 123) return error.SyntaxError;

    if (self._ready_state == .closing or self._ready_state == .closed) {
        return;
    }

    if (self._ready_state == .connecting) {
        // The error and close events are delivered asynchronously.
        self._ready_state = .closing;
        self._abandoned = true;
        return;
    }

    // 1005 = no status code in the close frame. A reason needs a code.
    self._close_code = code_ orelse if (reason.len > 0) 1000 else 1005;
    self._close_reason = try self._arena.dupe(u8, reason);
    try self.startClosing();
}

pub fn getUrl(self: *const WebSocket) []const u8 {
    return self._url;
}

pub fn getReadyState(self: *const WebSocket) u16 {
    return @backingInt(self._ready_state);
}

pub fn getBufferedAmount(self: *const WebSocket) u32 {
    var buffered = self._discarded_bytes;
    for (self._send_queue.items) |msg| {
        switch (msg) {
            .text, .binary => |byte_msg| buffered +|= byte_msg.data.len,
            .close => {},
        }
    }
    return std.math.cast(u32, buffered) orelse std.math.maxInt(u32);
}

pub fn getBinaryType(self: *const WebSocket) []const u8 {
    return @tagName(self._binary_type);
}

pub fn getProtocol(self: *const WebSocket) []const u8 {
    return self._protocol;
}

pub fn setBinaryType(self: *WebSocket, value: []const u8) void {
    if (std.meta.stringToEnum(BinaryType, value)) |bt| {
        self._binary_type = bt;
    }
}

pub fn getOnOpen(self: *const WebSocket) ?js.Function.Temp {
    return self._on_open;
}

pub fn setOnOpen(self: *WebSocket, cb_: ?js.Function) !void {
    if (self._on_open) |old| old.release();
    if (cb_) |cb| {
        self._on_open = try cb.tempWithThis(self);
    } else {
        self._on_open = null;
    }
}

pub fn getOnMessage(self: *const WebSocket) ?js.Function.Temp {
    return self._on_message;
}

pub fn setOnMessage(self: *WebSocket, cb_: ?js.Function) !void {
    if (self._on_message) |old| old.release();
    if (cb_) |cb| {
        self._on_message = try cb.tempWithThis(self);
    } else {
        self._on_message = null;
    }
}

pub fn getOnError(self: *const WebSocket) ?js.Function.Temp {
    return self._on_error;
}

pub fn setOnError(self: *WebSocket, cb_: ?js.Function) !void {
    if (self._on_error) |old| old.release();
    if (cb_) |cb| {
        self._on_error = try cb.tempWithThis(self);
    } else {
        self._on_error = null;
    }
}

pub fn getOnClose(self: *const WebSocket) ?js.Function.Temp {
    return self._on_close;
}

pub fn setOnClose(self: *WebSocket, cb_: ?js.Function) !void {
    if (self._on_close) |old| old.release();
    if (cb_) |cb| {
        self._on_close = try cb.tempWithThis(self);
    } else {
        self._on_close = null;
    }
}

fn dispatchOpenEvent(self: *WebSocket) !void {
    const exec = self._exec;
    const target = self.asEventTarget();

    if (exec.hasDirectListeners(target, "open", self._on_open)) {
        const event = try Event.initTrusted(comptime .wrap("open"), .{}, self._page);
        try exec.dispatch(target, event, self._on_open, .{ .context = "WebSocket open" });
    }
}

fn dispatchMessageEvent(self: *WebSocket, data: []const u8, frame_type: http.WsFrameType) !void {
    const exec = self._exec;
    if (!exec.canEnterJs(.allow_draining)) return;

    const target = self.asEventTarget();

    if (exec.hasDirectListeners(target, "message", self._on_message)) {
        const msg_data: MessageEvent.Data = if (frame_type == .binary)
            switch (self._binary_type) {
                .arraybuffer => .{ .arraybuffer = .{ .values = data } },
                .blob => blk: {
                    const blob = try Blob.initFromBytes(data, "", false, self._page);
                    blob.acquireRef();
                    break :blk .{ .blob = blob };
                },
            }
        else
            .{ .string = data };

        const origin = try std.fmt.allocPrint(exec.call_arena, "{s}//{s}", .{
            URL.getProtocol(self._url),
            URL.getHost(self._url),
        });
        const event = try MessageEvent.initTrusted(comptime .wrap("message"), .{
            .data = msg_data,
            .origin = origin,
        }, self._page);
        try exec.dispatch(target, event.asEvent(), self._on_message, .{ .context = "WebSocket message" });
    }
}

fn dispatchErrorEvent(self: *WebSocket) !void {
    const exec = self._exec;
    const target = self.asEventTarget();

    if (exec.hasDirectListeners(target, "error", self._on_error)) {
        const event = try Event.initTrusted(comptime .wrap("error"), .{}, self._page);
        try exec.dispatch(target, event, self._on_error, .{ .context = "WebSocket error" });
    }
}

fn dispatchCloseEvent(self: *WebSocket, code: u16, reason: []const u8, was_clean: bool) !void {
    const exec = self._exec;
    const target = self.asEventTarget();

    if (exec.hasDirectListeners(target, "close", self._on_close)) {
        const event = try CloseEvent.initTrusted(comptime .wrap("close"), .{
            .code = code,
            .reason = reason,
            .wasClean = was_clean,
        }, self._page);
        try exec.dispatch(target, event.asEvent(), self._on_close, .{ .context = "WebSocket close" });
    }
}

const Message = union(enum) {
    close,
    text: Content,
    binary: Content,

    const Content = struct {
        arena: Allocator,
        data: []const u8,
    };
    fn deinit(self: Message, page: *Page) void {
        switch (self) {
            .text, .binary => |msg| page.releaseArena(msg.arena),
            .close => {},
        }
    }
};

pub const JsApi = struct {
    pub const bridge = js.Bridge(WebSocket);

    pub const Meta = struct {
        pub const name = "WebSocket";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(WebSocket.init, .{ .dom_exception = true, .length = 1 });

    pub const CONNECTING = bridge.property(@backingInt(ReadyState.connecting), .{ .template = true });
    pub const OPEN = bridge.property(@backingInt(ReadyState.open), .{ .template = true });
    pub const CLOSING = bridge.property(@backingInt(ReadyState.closing), .{ .template = true });
    pub const CLOSED = bridge.property(@backingInt(ReadyState.closed), .{ .template = true });

    pub const url = bridge.accessor(WebSocket.getUrl, null, .{});
    pub const readyState = bridge.accessor(WebSocket.getReadyState, null, .{});
    pub const bufferedAmount = bridge.accessor(WebSocket.getBufferedAmount, null, .{});
    pub const binaryType = bridge.accessor(WebSocket.getBinaryType, WebSocket.setBinaryType, .{});

    pub const protocol = bridge.accessor(WebSocket.getProtocol, null, .{});
    pub const extensions = bridge.attribute("", .{});

    pub const onopen = bridge.accessor(WebSocket.getOnOpen, WebSocket.setOnOpen, .{});
    pub const onmessage = bridge.accessor(WebSocket.getOnMessage, WebSocket.setOnMessage, .{});
    pub const onerror = bridge.accessor(WebSocket.getOnError, WebSocket.setOnError, .{});
    pub const onclose = bridge.accessor(WebSocket.getOnClose, WebSocket.setOnClose, .{});

    pub const send = bridge.function(WebSocket.send, .{ .dom_exception = true });
    pub const close = bridge.function(WebSocket.close, .{ .dom_exception = true });
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: WebSocket" {
    try testing.htmlRunner("net/websocket.html", .{});
}
