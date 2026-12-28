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
const posix = @import("../../support/posix.zig");
const net = @import("../../support/net.zig");
const runtime_io = @import("../../support/io.zig");
const builtin = @import("builtin");

const log = @import("../../support/log.zig");
const URL = @import("../../core/browser/URL.zig");
const IpFilter = @import("IpFilter.zig");
const WsConnection = @import("WsConnection.zig");
const WebSocketProtocol = @import("WebSocketProtocol.zig");
const TlsIo = @import("TlsIo.zig");
const datetime = @import("../../support/datetime.zig");

const Allocator = std.mem.Allocator;
const IS_DEBUG = builtin.optimize == .debug;
const invalid_socket: posix.socket_t = -1;

/// Bounds everything from DNS to the upgrade response.
const connect_timeout_ms: u64 = 30 * std.time.ms_per_s;
const max_response_headers = 64 * 1024;

pub const FrameType = enum {
    text,
    binary,
    close,
    ping,
    pong,
    cont,
};

pub const State = enum {
    connecting,
    handshake,
    open,
    closed,
};

const Transport = enum {
    plain,
    tls,
};

/// What the client is waiting for while `state` is `.handshake`.
const Stage = enum {
    resolve_target,
    resolve_proxy,
    tcp,
    proxy_tunnel,
    tls,
    upgrade,
};

/// getaddrinfo only blocks, so it runs on its own thread. The thread and the
/// client each hold a reference; whichever lets go last frees the job.
const Lookup = struct {
    refs: std.atomic.Value(u8) = .init(2),
    done: std.atomic.Value(bool) = .init(false),
    host: []const u8,
    port: u16,
    address: ?net.Address = null,

    fn start(host: []const u8, port: u16) !*Lookup {
        const gpa = std.heap.c_allocator;
        const self = try gpa.create(Lookup);
        errdefer gpa.destroy(self);
        self.* = .{ .host = try gpa.dupe(u8, host), .port = port };
        errdefer gpa.free(self.host);
        const thread = try std.Thread.spawn(.{}, run, .{self});
        thread.detach();
        return self;
    }

    fn run(self: *Lookup) void {
        self.address = resolveAddress(std.heap.c_allocator, self.host, self.port) catch null;
        self.done.store(true, .release);
        self.release();
    }

    fn release(self: *Lookup) void {
        if (self.refs.fetchSub(1, .acq_rel) != 1) return;
        const gpa = std.heap.c_allocator;
        gpa.free(self.host);
        gpa.destroy(self);
    }
};

pub const StartOpts = struct {
    ip_filter: ?*const IpFilter = null,
    tls_verify: bool = true,
    cookie_header: ?[]const u8 = null,
    /// Stable browser-context proxy selected by Config/CDP. HTTP CONNECT is
    /// used for both ws:// and wss:// so the target never receives a direct
    /// socket from the browser process.
    proxy: ?[:0]const u8 = null,
    /// Canonical BrowserPersona User-Agent sent with the upgrade request.
    user_agent: []const u8 = "",
    /// Trust store for wss://, as PEM.
    ca_pem: ?[]const u8 = null,
};

pub const WebSocketClient = @This();

socket: posix.socket_t = invalid_socket,
socket_flags: usize = 0,
allocator: Allocator,
reader: ?WsConnection.Reader(false) = null,
handshake_buf: std.ArrayList(u8) = .empty,
set_cookies: std.ArrayList([]const u8) = .empty,
outbound: std.ArrayList(u8) = .empty,
outbound_pos: usize = 0,
negotiated_protocol: []const u8 = "",
/// Sec-WebSocket-Accept value the server must answer with.
accept_key: [28]u8 = undefined,
origin: []const u8 = "",
protocols: []const []const u8 = &.{},
cookie_header: ?[]const u8 = null,
user_agent: []const u8 = "",
state: State = .connecting,
transport: Transport = .plain,
tls: ?*TlsIo = null,

// Connection setup.
stage: Stage = .resolve_target,
deadline_ms: u64 = 0,
url: [:0]const u8 = "",
proxy: ?[:0]const u8 = null,
ip_filter: ?*const IpFilter = null,
tls_verify: bool = true,
ca_pem: ?[]const u8 = null,
lookup: ?*Lookup = null,
address: ?net.Address = null,
/// ws://localhost may retry over IPv4 once.
tried_loopback: bool = false,

/// Validate scheme and allocate state. TCP connect is deferred to `start`.
pub fn create(
    allocator: Allocator,
    url: [:0]const u8,
    origin: []const u8,
    protocols: []const []const u8,
) !WebSocketClient {
    if (!std.mem.startsWith(u8, url, "ws:") and !std.mem.startsWith(u8, url, "wss:")) {
        return error.SyntaxError;
    }

    var reader = try WsConnection.Reader(false).init(allocator);
    errdefer reader.deinit();

    return .{
        .allocator = allocator,
        .reader = reader,
        .origin = origin,
        .protocols = protocols,
    };
}

/// Starts connecting without blocking; poll() drives it to completion.
/// `url` and the slices in `opts` other than the proxy and user agent must
/// outlive the client.
pub fn start(self: *WebSocketClient, url: [:0]const u8, opts: StartOpts) void {
    if (self.state != .connecting) return;
    self.startImpl(url, opts) catch {
        self.state = .closed;
    };
}

fn startImpl(self: *WebSocketClient, url: [:0]const u8, opts: StartOpts) !void {
    self.url = url;
    self.cookie_header = opts.cookie_header;
    // The browser context may change these while the connection is being made.
    self.user_agent = try self.allocator.dupe(u8, opts.user_agent);
    if (opts.proxy) |proxy| {
        if (!std.mem.startsWith(u8, proxy, "http://")) return error.UnsupportedProxyScheme;
        self.proxy = try self.allocator.dupeSentinel(u8, proxy, 0);
    }
    self.ip_filter = opts.ip_filter;
    self.tls_verify = opts.tls_verify;
    self.ca_pem = opts.ca_pem;
    self.deadline_ms = datetime.milliTimestamp(.monotonic) + connect_timeout_ms;
    try self.resolve(URL.getHostname(url), try self.targetPort());
    self.stage = .resolve_target;
    self.state = .handshake;
}

fn isSecure(self: *const WebSocketClient) bool {
    return std.mem.startsWith(u8, self.url, "wss:");
}

fn targetPort(self: *const WebSocketClient) !u16 {
    const port = URL.getPort(self.url);
    if (port.len > 0) return std.fmt.parseInt(u16, port, 10);
    return if (self.isSecure()) 443 else 80;
}

/// Sets `address` at once for an IP literal, otherwise starts a lookup.
fn resolve(self: *WebSocketClient, host: []const u8, port: u16) !void {
    if (net.Address.parseIp(hostWithoutBrackets(host), port)) |address| {
        self.address = address;
    } else |_| {
        self.address = null;
        self.lookup = try Lookup.start(host, port);
    }
}

/// Null while the lookup is still running.
fn resolved(self: *WebSocketClient) !?net.Address {
    if (self.lookup) |lookup| {
        if (!lookup.done.load(.acquire)) return null;
        self.address = lookup.address;
        lookup.release();
        self.lookup = null;
        if (self.address == null) return error.UnknownHost;
    }
    const address = self.address.?;
    if (self.ip_filter) |filter| {
        if (filter.isBlockedAddress(address)) return error.ConnectionRefused;
    }
    return address;
}

/// Goes as far through connection setup as possible without blocking.
fn advance(self: *WebSocketClient) !PollResult {
    if (datetime.milliTimestamp(.monotonic) >= self.deadline_ms) return error.ConnectionTimedOut;

    while (true) {
        switch (self.stage) {
            .resolve_target => {
                const target = (try self.resolved()) orelse return .idle;
                if (self.proxy) |proxy| {
                    const port_text = URL.getPort(proxy);
                    const port = if (port_text.len == 0) 80 else try std.fmt.parseInt(u16, port_text, 10);
                    try self.resolve(URL.getHostname(proxy), port);
                    self.stage = .resolve_proxy;
                } else {
                    try self.openSocket(target);
                }
            },
            .resolve_proxy => {
                const proxy = (try self.resolved()) orelse return .idle;
                try self.openSocket(proxy);
            },
            .tcp => {
                var fds = [_]posix.pollfd{.{ .fd = self.socket, .events = posix.POLL.OUT, .revents = 0 }};
                if (try posix.poll(&fds, 0) == 0) return .idle;
                posix.socketError(self.socket) catch |err| {
                    try self.retryLoopback(err);
                    continue;
                };
                if (self.proxy) |proxy| {
                    const request = try buildProxyConnectRequest(
                        self.allocator,
                        proxy,
                        URL.getHostname(self.url),
                        try self.targetPort(),
                    );
                    defer self.allocator.free(request);
                    try self.outbound.appendSlice(self.allocator, request);
                    self.stage = .proxy_tunnel;
                } else {
                    try self.secureOrUpgrade();
                }
            },
            .proxy_tunnel => {
                if (!try self.readResponseHeaders()) return .idle;
                const response = self.handshake_buf.items;
                const status_line = response[0..std.mem.indexOf(u8, response, "\r\n").?];
                var fields = std.mem.splitScalar(u8, status_line, ' ');
                _ = fields.next();
                if (!std.mem.eql(u8, fields.next() orelse "", "200")) return error.ProxyConnectRejected;
                self.handshake_buf.clearRetainingCapacity();
                try self.secureOrUpgrade();
            },
            .tls => {
                if (!try self.tls.?.handshake()) return .idle;
                self.transport = .tls;
                try self.sendHandshake(self.url, self.origin, self.protocols);
                self.stage = .upgrade;
            },
            .upgrade => {
                if (!try self.readResponseHeaders()) return .idle;
                return self.processHandshake();
            },
        }
    }
}

fn openSocket(self: *WebSocketClient, address: net.Address) !void {
    const socket = try posix.socket(address.any.family, posix.SOCK.STREAM | posix.SOCK.NONBLOCK, 0);
    self.socket = socket;
    self.stage = .tcp;
    posix.connect(socket, &address.any, address.getOsSockLen()) catch |err| switch (err) {
        error.WouldBlock => {},
        else => try self.retryLoopback(err),
    };
}

fn retryLoopback(self: *WebSocketClient, err: anyerror) anyerror!void {
    // Never fall back to a direct target socket when a proxy route was
    // requested. That would leak traffic outside the browser context.
    const host = URL.getHostname(self.url);
    if (self.tried_loopback or self.proxy != null or err != error.ConnectionRefused or !isLocalhostHostname(host)) {
        return err;
    }
    self.tried_loopback = true;
    const v4 = net.Address.parseIp("127.0.0.1", try self.targetPort()) catch return err;
    if (self.ip_filter) |filter| {
        if (filter.isBlockedAddress(v4)) return error.ConnectionRefused;
    }
    posix.close(self.socket);
    self.socket = invalid_socket;
    try self.openSocket(v4);
}

/// The TCP or tunnel connection is up: start TLS, or go straight to the upgrade.
fn secureOrUpgrade(self: *WebSocketClient) !void {
    if (!self.isSecure()) {
        try self.sendHandshake(self.url, self.origin, self.protocols);
        self.stage = .upgrade;
        return;
    }
    const tls = try self.allocator.create(TlsIo);
    errdefer self.allocator.destroy(tls);
    tls.* = try TlsIo.init(URL.getHostname(self.url), self.socket, self.tls_verify, self.ca_pem);
    self.tls = tls;
    self.stage = .tls;
}

/// Sends what is queued, then collects a response up to its blank line.
fn readResponseHeaders(self: *WebSocketClient) !bool {
    try self.flushOutbound();
    if (self.state == .closed) return error.ConnectionRefused;
    if (self.outbound_pos < self.outbound.items.len) return false;

    // The first frames may arrive in the same read as the response headers.
    while (std.mem.indexOf(u8, self.handshake_buf.items, "\r\n\r\n") == null) {
        if (self.handshake_buf.items.len >= max_response_headers) return error.ResponseTooLarge;
        var chunk: [4096]u8 = undefined;
        const n = self.transportRead(&chunk) catch |err| switch (err) {
            error.WouldBlock => return false,
            else => return err,
        };
        if (n == 0) return error.ConnectionRefused;
        try self.handshake_buf.appendSlice(self.allocator, chunk[0..n]);
    }
    return true;
}

fn buildProxyConnectRequest(
    allocator: Allocator,
    proxy: [:0]const u8,
    target_host: []const u8,
    target_port: u16,
) ![]u8 {
    var request: std.ArrayList(u8) = .empty;
    errdefer request.deinit(allocator);
    const first_line = try std.fmt.allocPrint(
        allocator,
        "CONNECT {s}:{d} HTTP/1.1\r\nHost: {s}:{d}\r\nProxy-Connection: Keep-Alive\r\n",
        .{ target_host, target_port, target_host, target_port },
    );
    defer allocator.free(first_line);
    try request.appendSlice(allocator, first_line);

    const encoded_user = URL.getUsername(proxy);
    if (encoded_user.len > 0) {
        const user = try percentDecode(allocator, encoded_user);
        defer allocator.free(user);
        const password = try percentDecode(allocator, URL.getPassword(proxy));
        defer allocator.free(password);
        const credentials = try std.fmt.allocPrint(allocator, "{s}:{s}", .{ user, password });
        defer allocator.free(credentials);
        const encoded_len = std.base64.standard.Encoder.calcSize(credentials.len);
        const encoded = try allocator.alloc(u8, encoded_len);
        defer allocator.free(encoded);
        _ = std.base64.standard.Encoder.encode(encoded, credentials);
        const authorization = try std.fmt.allocPrint(allocator, "Proxy-Authorization: Basic {s}\r\n", .{encoded});
        defer allocator.free(authorization);
        try request.appendSlice(allocator, authorization);
    }
    try request.appendSlice(allocator, "\r\n");
    return request.toOwnedSlice(allocator);
}

fn percentDecode(allocator: Allocator, encoded: []const u8) ![]u8 {
    var out: std.ArrayList(u8) = .empty;
    errdefer out.deinit(allocator);
    var i: usize = 0;
    while (i < encoded.len) {
        if (encoded[i] == '%' and i + 2 < encoded.len) {
            const high = std.fmt.charToDigit(encoded[i + 1], 16) catch return error.InvalidProxyCredentials;
            const low = std.fmt.charToDigit(encoded[i + 2], 16) catch return error.InvalidProxyCredentials;
            try out.append(allocator, (high << 4) | low);
            i += 3;
        } else {
            try out.append(allocator, encoded[i]);
            i += 1;
        }
    }
    return out.toOwnedSlice(allocator);
}

test "WebSocket subprotocol must be one that was requested" {
    try std.testing.expect(protocolAcceptable(&.{}, ""));
    try std.testing.expect(protocolAcceptable(&.{ "chat", "json" }, "json"));
    try std.testing.expect(!protocolAcceptable(&.{}, "chat"));
    try std.testing.expect(!protocolAcceptable(&.{"chat"}, ""));
    try std.testing.expect(!protocolAcceptable(&.{"chat"}, "Chat"));
}

test "WebSocket HTTP proxy CONNECT uses decoded Basic credentials" {
    const allocator = std.testing.allocator;
    const request = try buildProxyConnectRequest(
        allocator,
        "http://user%40example:p%40ss@127.0.0.1:8080",
        "echo.example",
        443,
    );
    defer allocator.free(request);
    try std.testing.expect(std.mem.startsWith(u8, request, "CONNECT echo.example:443 HTTP/1.1\r\n"));
    try std.testing.expect(std.mem.indexOf(u8, request, "Proxy-Authorization: Basic dXNlckBleGFtcGxlOnBAc3M=\r\n") != null);
}

fn transportRead(self: *WebSocketClient, buf: []u8) !usize {
    return switch (self.transport) {
        .plain => posix.read(self.socket, buf),
        .tls => self.tls.?.read(buf),
    };
}

fn transportWrite(self: *WebSocketClient, data: []const u8) !usize {
    return switch (self.transport) {
        .plain => posix.write(self.socket, data),
        .tls => self.tls.?.write(data),
    };
}

pub fn deinit(self: *WebSocketClient) void {
    if (self.lookup) |lookup| lookup.release();
    if (self.tls) |tls| {
        tls.deinit();
        self.allocator.destroy(tls);
    }
    if (self.reader) |*r| r.deinit();
    self.handshake_buf.deinit(self.allocator);
    for (self.set_cookies.items) |cookie| {
        self.allocator.free(cookie);
    }
    self.set_cookies.deinit(self.allocator);
    self.outbound.deinit(self.allocator);
    if (self.socket != invalid_socket) posix.close(self.socket);
    self.socket = invalid_socket;
    self.state = .closed;
}

pub fn poll(self: *WebSocketClient) !PollResult {
    switch (self.state) {
        .connecting, .closed => return .closed,
        .handshake => return self.advance() catch |err| {
            log.warn(.websocket, "connect failed", .{ .err = err, .url = self.url });
            self.state = .closed;
            return .closed;
        },
        .open => {},
    }

    // Deliver frames already buffered before reading again: the peer may have
    // closed the connection right after sending them.
    if (self.reader) |*r| {
        if (r.len > 0) {
            const buffered = try self.processFrames();
            if (buffered != .idle) return buffered;
        }
    }

    if (self.outbound_pos < self.outbound.items.len) {
        try self.flushOutbound();
    }

    const reader = &(self.reader orelse return .closed);
    const n = self.transportRead(reader.readBuf()) catch |err| switch (err) {
        error.WouldBlock => return self.processFrames(),
        else => {
            self.state = .closed;
            return .closed;
        },
    };

    if (n == 0) {
        self.state = .closed;
        return .closed;
    }
    reader.len += n;

    const result = try self.processFrames();

    if (self.outbound_pos < self.outbound.items.len) {
        try self.flushOutbound();
    }

    return result;
}

pub fn queueFrame(self: *WebSocketClient, frame_type: FrameType, payload: []const u8) !void {
    if (self.state != .open) return error.InvalidState;

    var mask_key: [4]u8 = undefined;
    runtime_io.get().random(&mask_key);

    const opcode: WebSocketProtocol.Opcode = switch (frame_type) {
        .text => .text,
        .binary => .binary,
        .close => .close,
        .ping => .ping,
        .pong => .pong,
        .cont => .continuation,
    };

    const frame_len = try WebSocketProtocol.encodedSize(payload.len, true);
    const prev_len = self.outbound.items.len;
    try self.outbound.ensureTotalCapacity(self.allocator, prev_len + frame_len);
    self.outbound.items.len = prev_len + frame_len;
    errdefer self.outbound.items.len = prev_len;

    const written = try WebSocketProtocol.encode(
        self.outbound.items[prev_len..],
        opcode,
        true,
        payload,
        mask_key,
    );
    std.debug.assert(written == frame_len);

    try self.flushOutbound();
}

fn flushOutbound(self: *WebSocketClient) !void {
    if (self.socket == invalid_socket) return;

    while (self.outbound_pos < self.outbound.items.len) {
        const written = self.transportWrite(self.outbound.items[self.outbound_pos..]) catch |err| switch (err) {
            error.WouldBlock => return,
            else => {
                self.state = .closed;
                return;
            },
        };
        if (written == 0) {
            self.state = .closed;
            return;
        }
        self.outbound_pos += written;
    }
    self.outbound.clearRetainingCapacity();
    self.outbound_pos = 0;
}

pub const PollResult = union(enum) {
    idle,
    open: struct {
        protocol: []const u8,
        set_cookies: []const []const u8,
    },
    message: struct { frame_type: FrameType, data: []const u8, owned: bool },
    closed,
};

pub fn takeSetCookies(self: *WebSocketClient) []const []const u8 {
    const items = self.set_cookies.items;
    self.set_cookies.clearRetainingCapacity();
    return items;
}

/// The server must choose one of the requested subprotocols, and none if none
/// were requested.
fn protocolAcceptable(requested: []const []const u8, chosen: []const u8) bool {
    if (requested.len == 0) return chosen.len == 0;
    for (requested) |protocol| {
        if (std.mem.eql(u8, protocol, chosen)) return true;
    }
    return false;
}

fn processHandshake(self: *WebSocketClient) !PollResult {
    const reader = &(self.reader orelse return .closed);
    try self.handshake_buf.appendSlice(self.allocator, reader.buf[0..reader.len]);
    reader.len = 0;

    const buf = self.handshake_buf.items;
    const headers_at = std.mem.indexOf(u8, buf, "\r\n\r\n") orelse return .idle;
    const headers = buf[0 .. headers_at + 4];

    const status_line = headers[0..std.mem.indexOf(u8, headers, "\r\n").?];
    if (std.mem.indexOf(u8, status_line, " 101") == null) {
        self.state = .closed;
        return .closed;
    }

    var got_upgrade = false;
    var got_accept = false;
    var got_extensions = false;
    var protocol: []const u8 = "";

    var lines = std.mem.splitSequence(u8, headers, "\r\n");
    _ = lines.next();

    while (lines.next()) |line| {
        if (line.len == 0) break;
        const colon = std.mem.indexOfScalar(u8, line, ':') orelse continue;
        const name = std.mem.trim(u8, line[0..colon], " \t");
        const value = std.mem.trim(u8, line[colon + 1 ..], " \t");

        if (std.ascii.eqlIgnoreCase(name, "upgrade")) {
            if (std.ascii.eqlIgnoreCase(value, "websocket")) got_upgrade = true;
        } else if (std.ascii.eqlIgnoreCase(name, "sec-websocket-accept")) {
            got_accept = std.mem.eql(u8, value, &self.accept_key);
        } else if (std.ascii.eqlIgnoreCase(name, "sec-websocket-extensions")) {
            // None were offered, so the server may not select any.
            got_extensions = true;
        } else if (std.ascii.eqlIgnoreCase(name, "sec-websocket-protocol")) {
            protocol = try self.allocator.dupe(u8, value);
        } else if (std.ascii.eqlIgnoreCase(name, "set-cookie")) {
            try self.set_cookies.append(self.allocator, try self.allocator.dupe(u8, value));
        }
    }

    if (!got_upgrade or !got_accept or got_extensions or !protocolAcceptable(self.protocols, protocol)) {
        self.state = .closed;
        return .closed;
    }

    self.negotiated_protocol = protocol;

    // Bytes after the HTTP headers may already contain WebSocket frames (common
    // when the TLS read returns the 101 response plus the first server frame).
    const trailing = buf[headers.len..];
    if (trailing.len > 0) {
        if (reader.len + trailing.len > reader.buf.len) return error.BufferOverflow;
        @memcpy(reader.buf[reader.len .. reader.len + trailing.len], trailing);
        reader.len += trailing.len;
    }

    self.handshake_buf.clearRetainingCapacity();
    self.state = .open;

    if (comptime IS_DEBUG) {
        log.debug(.websocket, "native handshake complete", .{ .protocol = protocol });
    }

    return .{ .open = .{ .protocol = protocol, .set_cookies = self.set_cookies.items } };
}

fn processFrames(self: *WebSocketClient) !PollResult {
    const reader = &(self.reader orelse return .closed);
    while (true) {
        const msg = reader.next() catch {
            self.state = .closed;
            return .closed;
        } orelse break;

        const frame_type: FrameType = switch (msg.type) {
            .text => .text,
            .binary => .binary,
            .close => .close,
            .ping => .ping,
            .pong => .pong,
        };

        if (msg.type == .ping) {
            try self.queueFrame(.pong, msg.data);
            if (msg.cleanup_fragment) reader.cleanup();
            continue;
        }

        if (msg.cleanup_fragment) {
            const data = try self.allocator.dupe(u8, msg.data);
            reader.cleanup();
            return .{ .message = .{ .frame_type = frame_type, .data = data, .owned = true } };
        }

        return .{ .message = .{ .frame_type = frame_type, .data = msg.data, .owned = false } };
    }

    reader.compact();
    return .idle;
}

fn sendHandshake(self: *WebSocketClient, url: [:0]const u8, origin: []const u8, protocols: []const []const u8) !void {
    var pathname = URL.getPathname(url);
    if (pathname.len == 0) pathname = "/";
    const search = URL.getSearch(url);

    var key_bytes: [16]u8 = undefined;
    runtime_io.get().random(&key_bytes);
    var key_b64_buf: [32]u8 = undefined;
    const key_b64 = std.base64.standard.Encoder.encode(&key_b64_buf, &key_bytes);

    var req: std.Io.Writer.Allocating = .init(self.allocator);
    defer req.deinit();
    const writer = &req.writer;

    var sha = std.crypto.hash.Sha1.init(.{});
    sha.update(key_b64);
    sha.update("258EAFA5-E914-47DA-95CA-C5AB0DC85B11");
    var digest: [20]u8 = undefined;
    sha.final(&digest);
    _ = std.base64.standard.Encoder.encode(&self.accept_key, &digest);

    const host = URL.getHost(url);
    try writer.print(
        "GET {s}{s} HTTP/1.1\r\n" ++
            "Host: {s}\r\n" ++
            "Connection: Upgrade\r\n" ++
            "Upgrade: websocket\r\n" ++
            "Sec-WebSocket-Version: 13\r\n" ++
            "Sec-WebSocket-Key: {s}\r\n",
        .{ pathname, search, host, key_b64 },
    );

    if (origin.len > 0 and !std.mem.eql(u8, origin, "null")) {
        try writer.print("Origin: {s}\r\n", .{origin});
    }
    if (self.user_agent.len > 0) {
        try writer.print("User-Agent: {s}\r\n", .{self.user_agent});
    }

    if (protocols.len > 0) {
        const joined = try std.mem.join(self.allocator, ", ", protocols);
        defer self.allocator.free(joined);
        try writer.print("Sec-WebSocket-Protocol: {s}\r\n", .{joined});
    }

    if (self.cookie_header) |cookies| {
        if (cookies.len > 0) {
            try writer.print("Cookie: {s}\r\n", .{cookies});
        }
    }

    try writer.writeAll("\r\n");
    try self.outbound.appendSlice(self.allocator, req.written());
}

fn hostWithoutBrackets(host: []const u8) []const u8 {
    if (host.len >= 2 and host[0] == '[' and host[host.len - 1] == ']')
        return host[1 .. host.len - 1];
    return host;
}

fn isLiteralIpv6Host(host: []const u8) bool {
    return std.mem.indexOfScalar(u8, hostWithoutBrackets(host), ':') != null;
}

fn isLocalhostHostname(host: []const u8) bool {
    const clean = hostWithoutBrackets(host);
    if (isLiteralIpv6Host(host)) return false;
    return std.ascii.eqlIgnoreCase(clean, "localhost") or std.mem.eql(u8, clean, "127.0.0.1");
}

fn connectTcp(address: net.Address) !posix.socket_t {
    const socket = try posix.socket(address.any.family, posix.SOCK.STREAM, 0);
    errdefer posix.close(socket);
    try posix.connect(socket, &address.any, address.getOsSockLen());
    return socket;
}

fn resolveAddress(allocator: Allocator, host: []const u8, port: u16) !net.Address {
    const clean = hostWithoutBrackets(host);

    // Literal IPv4/IPv6 (e.g. 127.0.0.1, ::1, [2001:db8::1]) bypass getaddrinfo.
    if (net.Address.parseIp(clean, port)) |addr| return addr else |_| {}

    const c = @import("c_netdb");

    const host_z = try std.fmt.allocPrintSentinel(allocator, "{s}", .{clean}, 0);
    defer allocator.free(host_z);

    var port_buf: [16]u8 = undefined;
    const port_slice = try std.fmt.bufPrint(&port_buf, "{d}", .{port});
    const port_z = try std.fmt.allocPrintSentinel(allocator, "{s}", .{port_slice}, 0);
    defer allocator.free(port_z);

    var hints: c.struct_addrinfo = std.mem.zeroes(c.struct_addrinfo);
    hints.ai_family = c.AF_UNSPEC;
    hints.ai_socktype = c.SOCK_STREAM;

    var res: ?*c.struct_addrinfo = null;
    if (c.getaddrinfo(host_z.ptr, port_z.ptr, &hints, &res) != 0) return error.UnknownHost;
    defer c.freeaddrinfo(res);

    // Prefer IPv4 over IPv6: WPT h2 servers often bind IPv4-only while getaddrinfo
    // may list ::1 before 127.0.0.1 for "localhost".
    var cur = res;
    var fallback: ?net.Address = null;
    while (cur) |ai| : (cur = ai.ai_next) {
        if (ai.ai_addr == null) continue;
        const sa: *posix.sockaddr = @ptrCast(@alignCast(ai.ai_addr));
        const addr = net.Address.initPosix(@ptrCast(@alignCast(sa)));
        if (addr.any.family == posix.AF.INET) return addr;
        if (fallback == null) fallback = addr;
    }

    if (fallback) |addr| {
        if (addr.any.family == posix.AF.INET6 and isLocalhostHostname(host)) {
            if (net.Address.parseIp("127.0.0.1", port)) |v4| return v4 else |_| {}
        }
        return addr;
    }
    return error.UnknownHost;
}
