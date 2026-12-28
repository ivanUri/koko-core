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

//! TLS client I/O over a connected TCP socket (BoringSSL).

const std = @import("std");
const posix = std.posix;

const ssl_c = @import("c_openssl");

const TlsIo = @This();

ctx: *ssl_c.SSL_CTX,
ssl: *ssl_c.SSL,
handshake_complete: bool = false,

/// Chrome offers only http/1.1 when it opens a connection for a WebSocket.
const alpn_protos = "\x08http/1.1";

/// `ca_pem` is the trust store used to verify the peer.
pub fn init(hostname: []const u8, socket: posix.socket_t, verify_peer: bool, ca_pem: ?[]const u8) !TlsIo {
    const method = ssl_c.TLS_client_method() orelse return error.SslInitFailed;
    const ctx = ssl_c.SSL_CTX_new(method) orelse return error.SslInitFailed;
    errdefer ssl_c.SSL_CTX_free(ctx);

    if (ssl_c.SSL_CTX_set_alpn_protos(ctx, alpn_protos, alpn_protos.len) != 0) {
        return error.SslInitFailed;
    }

    if (verify_peer) {
        // Without a trust store every certificate fails, which is the safe side.
        if (ca_pem) |pem| try addTrustedCerts(ctx, pem);
        _ = ssl_c.SSL_CTX_set_verify(ctx, ssl_c.SSL_VERIFY_PEER, null);
    } else {
        _ = ssl_c.SSL_CTX_set_verify(ctx, ssl_c.SSL_VERIFY_NONE, null);
    }

    const ssl = ssl_c.SSL_new(ctx) orelse return error.SslInitFailed;
    errdefer ssl_c.SSL_free(ssl);

    _ = ssl_c.SSL_set_mode(ssl, ssl_c.SSL_MODE_ENABLE_PARTIAL_WRITE);

    if (ssl_c.SSL_set_fd(ssl, @intCast(socket)) != 1) return error.SslInitFailed;

    const bare = std.mem.trim(u8, hostname, "[]");
    const host_z = try std.fmt.allocPrintSentinel(std.heap.c_allocator, "{s}", .{bare}, 0);
    defer std.heap.c_allocator.free(host_z);

    // An IP address is matched against the certificate's IP entries and is
    // never sent as SNI.
    const param = ssl_c.SSL_get0_param(ssl);
    if (ssl_c.X509_VERIFY_PARAM_set1_ip_asc(param, host_z.ptr) != 1) {
        _ = ssl_c.SSL_set_tlsext_host_name(ssl, host_z.ptr);
        if (verify_peer and ssl_c.SSL_set1_host(ssl, host_z.ptr) != 1) return error.SslInitFailed;
    }

    return .{ .ctx = ctx, .ssl = ssl };
}

fn addTrustedCerts(ctx: *ssl_c.SSL_CTX, pem: []const u8) !void {
    const bio = ssl_c.BIO_new_mem_buf(pem.ptr, @intCast(pem.len)) orelse return error.SslInitFailed;
    defer _ = ssl_c.BIO_free(bio);

    const store = ssl_c.SSL_CTX_get_cert_store(ctx);
    while (ssl_c.PEM_read_bio_X509(bio, null, null, null)) |cert| {
        defer ssl_c.X509_free(cert);
        _ = ssl_c.X509_STORE_add_cert(store, cert);
    }
    // Reaching the end of the bundle leaves an error on the queue.
    ssl_c.ERR_clear_error();
}

pub fn deinit(self: *TlsIo) void {
    // SSL_shutdown is only valid after a completed SSL state machine. A
    // timed-out HMR handshake can leave BoringSSL's SSL3 state incomplete;
    // calling shutdown on that object trips an internal null dereference.
    if (self.handshake_complete) _ = ssl_c.SSL_shutdown(self.ssl);
    ssl_c.SSL_free(self.ssl);
    ssl_c.SSL_CTX_free(self.ctx);
}

/// Advances the handshake without blocking. True once it has completed.
pub fn handshake(self: *TlsIo) !bool {
    const rc = ssl_c.SSL_connect(self.ssl);
    if (rc == 1) {
        self.handshake_complete = true;
        return true;
    }
    return switch (ssl_c.SSL_get_error(self.ssl, rc)) {
        ssl_c.SSL_ERROR_WANT_READ, ssl_c.SSL_ERROR_WANT_WRITE => false,
        ssl_c.SSL_ERROR_SSL => error.SslProtocolError,
        else => error.TlsHandshakeFailed,
    };
}

pub fn read(self: *TlsIo, buf: []u8) !usize {
    const n = ssl_c.SSL_read(self.ssl, buf.ptr, @intCast(buf.len));
    if (n > 0) return @intCast(n);
    return try mapSslError(self.ssl, n);
}

pub fn write(self: *TlsIo, data: []const u8) !usize {
    const n = ssl_c.SSL_write(self.ssl, data.ptr, @intCast(data.len));
    if (n > 0) return @intCast(n);
    return try mapSslError(self.ssl, n);
}

fn mapSslError(ssl: *ssl_c.SSL, rc: c_int) !usize {
    const err = ssl_c.SSL_get_error(ssl, rc);
    switch (err) {
        ssl_c.SSL_ERROR_ZERO_RETURN => return 0,
        ssl_c.SSL_ERROR_WANT_READ, ssl_c.SSL_ERROR_WANT_WRITE => return error.WouldBlock,
        ssl_c.SSL_ERROR_SSL => return error.SslProtocolError,
        else => return error.TlsIoError,
    }
}
