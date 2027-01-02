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

//! Interprets `CryptoKey` for HMAC.

const std = @import("std");
const assert = @import("../../../../support/assert.zig").assert;
const crypto = @import("../../../../support/sys/libcrypto.zig");

const js = @import("../../../js/js.zig");
const Execution = js.Execution;
const algorithm = @import("algorithm.zig");

const CryptoKey = @import("../webcrypto/CryptoKey.zig");
const common = @import("common.zig");

pub fn importJwk(
    params: algorithm.Init.HmacImport,
    kty: []const u8,
    encoded_key: []const u8,
    alg: ?[]const u8,
    ext: ?bool,
    key_ops: ?[]const []const u8,
    extractable: bool,
    key_usages: []const []const u8,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    if (!std.mem.eql(u8, kty, "oct") or (ext != null and !ext.? and extractable)) {
        return local.rejectPromise(.{ .dom_exception = .{ .err = error.DataError } });
    }
    if (key_ops) |ops| {
        for (key_usages) |usage| {
            if (!contains(ops, usage)) {
                return local.rejectPromise(.{ .dom_exception = .{ .err = error.DataError } });
            }
        }
    }
    if (alg) |name| {
        const expected = expectedJwkAlgorithm(params) orelse {
            return local.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } });
        };
        if (!std.mem.eql(u8, name, expected)) {
            return local.rejectPromise(.{ .dom_exception = .{ .err = error.DataError } });
        }
    }
    const decoded = common.base64Decode(exec.call_arena, encoded_key) catch |err| {
        return local.rejectPromise(.{ .dom_exception = .{ .err = err } });
    };
    return importKey(params, decoded, extractable, key_usages, exec);
}

fn contains(values: []const []const u8, needle: []const u8) bool {
    for (values) |value| if (std.mem.eql(u8, value, needle)) return true;
    return false;
}

fn expectedJwkAlgorithm(params: algorithm.Init.HmacImport) ?[]const u8 {
    const hash = switch (params.hash) {
        .string => |value| value,
        .object => |value| value.name,
    };
    if (std.ascii.eqlIgnoreCase(hash, "SHA-256")) return "HS256";
    if (std.ascii.eqlIgnoreCase(hash, "SHA-384")) return "HS384";
    if (std.ascii.eqlIgnoreCase(hash, "SHA-512")) return "HS512";
    return null;
}

/// The JWK "alg" of an HMAC key.
pub fn jwkAlgorithm(key: *const CryptoKey) ?[]const u8 {
    const digest = key.getDigest();
    if (digest == crypto.EVP_sha1()) return "HS1";
    if (digest == crypto.EVP_sha256()) return "HS256";
    if (digest == crypto.EVP_sha384()) return "HS384";
    if (digest == crypto.EVP_sha512()) return "HS512";
    return null;
}

pub fn init(
    params: algorithm.Init.HmacKeyGen,
    extractable: bool,
    key_usages: []const []const u8,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    // Per spec, an unrecognized hash is caught during algorithm normalization
    // and surfaces as NotSupportedError.
    const digest = crypto.findDigest(switch (params.hash) {
        .string => |str| str,
        .object => |obj| obj.name,
    }) catch return local.rejectPromise(.{
        .dom_exception = .{ .err = error.NotSupported },
    });

    // HMAC only accepts sign / verify; any other usage is a SyntaxError per
    // the spec, even when the entry exists elsewhere in CryptoKey.Usages.
    var mask: u8 = 0;
    for (key_usages) |usage| {
        if (std.mem.eql(u8, usage, "sign")) {
            mask |= CryptoKey.Usages.sign;
        } else if (std.mem.eql(u8, usage, "verify")) {
            mask |= CryptoKey.Usages.verify;
        } else {
            return local.rejectPromise(.{
                .dom_exception = .{ .err = error.SyntaxError },
            });
        }
    }
    if (key_usages.len == 0) {
        return local.rejectPromise(.{
            .dom_exception = .{ .err = error.SyntaxError },
        });
    }

    const block_size: usize = blk: {
        // Caller provides this in bits, not bytes.
        if (params.length) |length| {
            break :blk length >> 3;
        }
        // Prefer block size of the hash function instead.
        break :blk crypto.EVP_MD_block_size(digest);
    };

    // Should we reject this in promise too?
    const key = try exec.arena.alloc(u8, block_size);
    errdefer exec.arena.free(key);

    // HMAC is simply CSPRNG.
    const res = crypto.RAND_bytes(key.ptr, key.len);
    assert(res == 1, "HMAC.init", .{ .res = res });

    const crypto_key = try exec._factory.create(CryptoKey{
        ._type = .hmac,
        ._extractable = extractable,
        ._usages = mask,
        ._key = key,
        ._vary = .{ .digest = digest },
    });

    return local.resolvePromise(crypto_key);
}

/// Import a raw HMAC key (Web Crypto `importKey("raw", …, {name:"HMAC", hash})`).
/// Used by AWS WAF challenge.js token signing (Amazon.com Bot Control).
pub fn importKey(
    params: algorithm.Init.HmacKeyGen,
    key_data: []const u8,
    extractable: bool,
    key_usages: []const []const u8,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    const crypto_key = createKey(params, key_data, extractable, key_usages, exec) catch |err| switch (err) {
        error.OutOfMemory => return error.OutOfMemory,
        else => return local.rejectPromise(.{ .dom_exception = .{ .err = err } }),
    };
    return local.resolvePromise(crypto_key);
}

pub fn createKey(
    params: algorithm.Init.HmacKeyGen,
    key_data: []const u8,
    extractable: bool,
    key_usages: []const []const u8,
    exec: *const Execution,
) !*CryptoKey {
    if (!std.ascii.eqlIgnoreCase(params.name, "HMAC")) {
        return error.NotSupported;
    }

    const digest = crypto.findDigest(switch (params.hash) {
        .string => |str| str,
        .object => |obj| obj.name,
    }) catch return error.NotSupported;

    var mask: u8 = 0;
    for (key_usages) |usage| {
        if (std.mem.eql(u8, usage, "sign")) {
            mask |= CryptoKey.Usages.sign;
        } else if (std.mem.eql(u8, usage, "verify")) {
            mask |= CryptoKey.Usages.verify;
        } else {
            return error.SyntaxError;
        }
    }
    if (key_usages.len == 0) {
        return error.SyntaxError;
    }

    if (key_data.len == 0) {
        return error.OperationError;
    }

    // Optional length (bits) must match raw key material size when provided.
    if (params.length) |length_bits| {
        if (length_bits == 0 or length_bits % 8 != 0 or length_bits / 8 != key_data.len) {
            return error.OperationError;
        }
    }

    const key = try exec.arena.dupe(u8, key_data);

    return exec._factory.create(CryptoKey{
        ._type = .hmac,
        ._extractable = extractable,
        ._usages = mask,
        ._key = key,
        ._vary = .{ .digest = digest },
    });
}

pub fn sign(
    algo: algorithm.Sign,
    crypto_key: *const CryptoKey,
    data: []const u8,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    var resolver = local.createPromiseResolver();

    if (!algo.isHMAC() or !crypto_key.canSign()) {
        resolver.rejectError("HMAC.sign", .{ .dom_exception = .{ .err = error.InvalidAccessError } });
        return resolver.promise();
    }

    const buffer = try exec.call_arena.alloc(u8, crypto.EVP_MD_size(crypto_key.getDigest()));
    var out_len: u32 = 0;
    // Try to sign.
    _ = crypto.HMAC(
        crypto_key.getDigest(),
        @ptrCast(crypto_key._key.ptr),
        crypto_key._key.len,
        data.ptr,
        data.len,
        buffer.ptr,
        &out_len,
    ) orelse {
        exec.call_arena.free(buffer);
        // Failure.
        resolver.rejectError("HMAC.sign", .{ .dom_exception = .{ .err = error.InvalidAccessError } });
        return resolver.promise();
    };

    // Success.
    resolver.resolve("HMAC.sign", js.ArrayBuffer{ .values = buffer[0..out_len] });
    return resolver.promise();
}

pub fn verify(
    crypto_key: *const CryptoKey,
    signature: []const u8,
    data: []const u8,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    var resolver = local.createPromiseResolver();

    if (!crypto_key.canVerify()) {
        resolver.rejectError("HMAC.verify", .{ .dom_exception = .{ .err = error.InvalidAccessError } });
        return resolver.promise();
    }

    var buffer: [crypto.EVP_MAX_MD_BLOCK_SIZE]u8 = undefined;
    var out_len: u32 = 0;
    // Try to sign.
    const signed = crypto.HMAC(
        crypto_key.getDigest(),
        @ptrCast(crypto_key._key.ptr),
        crypto_key._key.len,
        data.ptr,
        data.len,
        &buffer,
        &out_len,
    ) orelse {
        resolver.resolve("HMAC.verify", false);
        return resolver.promise();
    };

    // CRYPTO_memcmp compare in constant time so prohibits time-based attacks.
    const res = crypto.CRYPTO_memcmp(signed, @ptrCast(signature.ptr), signature.len);
    resolver.resolve("HMAC.verify", res == 0);
    return resolver.promise();
}
