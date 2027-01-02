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
const assert = @import("../../../../support/assert.zig").assert;
const crypto = @import("../../../../support/sys/libcrypto.zig");

const Frame = @import("../../../browser/Frame.zig");
const js = @import("../../../js/js.zig");
const Execution = js.Execution;

const CryptoKey = @import("CryptoKey.zig");

const algorithm = @import("../crypto/algorithm.zig");
const AES = @import("../crypto/AES.zig");
const EC = @import("../crypto/EC.zig");
const HMAC = @import("../crypto/HMAC.zig");
const RSA = @import("../crypto/RSA.zig");
const X25519 = @import("../crypto/X25519.zig");
const MLKEM = @import("../crypto/MLKEM.zig");
const support = @import("support.zig");
const c = @import("c_openssl");
const KDF = @import("../crypto/KDF.zig");
const common = @import("../crypto/common.zig");

const log = @import("../../../../support/log.zig");
const String = @import("../../../../support/string.zig").String;

const JsonWebKey = struct {
    kty: []const u8,
    k: ?[]const u8 = null,
    crv: ?[]const u8 = null,
    x: ?[]const u8 = null,
    y: ?[]const u8 = null,
    d: ?[]const u8 = null,
    alg: ?[]const u8 = null,
    ext: ?bool = null,
    key_ops: ?[]const []const u8 = null,
};

const KeyData = union(enum) {
    bytes: []const u8,
    jwk: JsonWebKey,
};

/// The SubtleCrypto interface of the Web Crypto API provides a number of low-level
/// cryptographic functions.
/// https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto
/// https://w3c.github.io/webcrypto/#subtlecrypto-interface
const SubtleCrypto = @This();
/// Don't optimize away the type.
_pad: bool = false,

/// Generate a new key (for symmetric algorithms) or key pair (for public-key algorithms).
pub fn generateKey(
    _: *const SubtleCrypto,
    algo: algorithm.Init,
    extractable: bool,
    key_usages: []const []const u8,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    switch (algo) {
        .hmac_key_gen => |params| return HMAC.init(params, extractable, key_usages, exec),
        .aes_key_gen => |params| {
            AES.validate(params, key_usages) catch |err| {
                return local.rejectPromise(.{ .dom_exception = .{ .err = err } });
            };
            if (!std.ascii.eqlIgnoreCase(params.name, "AES-GCM")) {
                return local.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } });
            }
            var mask: u8 = 0;
            for (key_usages) |usage| {
                if (std.mem.eql(u8, usage, "encrypt")) mask |= CryptoKey.Usages.encrypt else if (std.mem.eql(u8, usage, "decrypt")) mask |= CryptoKey.Usages.decrypt else if (std.mem.eql(u8, usage, "wrapKey")) mask |= CryptoKey.Usages.wrapKey else if (std.mem.eql(u8, usage, "unwrapKey")) mask |= CryptoKey.Usages.unwrapKey;
            }
            const key = try exec.arena.alloc(u8, params.length / 8);
            errdefer exec.arena.free(key);
            if (crypto.RAND_bytes(key.ptr, key.len) != 1) {
                return local.rejectPromise(.{ .dom_exception = .{ .err = error.OperationError } });
            }
            const crypto_key = try exec._factory.create(CryptoKey{
                ._type = .aes,
                ._extractable = extractable,
                ._usages = mask,
                ._key = key,
                ._vary = .{ .aes = {} },
            });
            return local.resolvePromise(crypto_key);
        },
        .ec_key_gen => |params| {
            const pair = EC.generateKey(params, extractable, key_usages, exec) catch |err| return rejectWith(local, err);
            return local.resolvePromise(pair);
        },
        .rsa_hashed_key_gen => |params| {
            RSA.validate(params, key_usages) catch |err| {
                return local.rejectPromise(.{ .dom_exception = .{ .err = err } });
            };
            log.warn(.not_implemented, "generateKey", .{ .name = params.name });
        },
        .name => |js_name| return generateKeyFromName(try js_name.toSSO(false), extractable, key_usages, exec),
        .object => |object| return generateKeyFromName(try object.name.toSSO(false), extractable, key_usages, exec),
        .invalid => return local.rejectPromise(.{ .type_error = "invalid algorithm" }),
    }

    return local.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } });
}

fn generateKeyFromName(
    name: String,
    extractable: bool,
    key_usages: []const []const u8,
    exec: *const Execution,
) !js.Promise {
    return _generateKeyFromName(name, extractable, key_usages, exec) catch |err| {
        const local = exec.context.local orelse return error.JsEntryIllegal;
        return local.rejectPromise(.{ .dom_exception = .{ .err = err } });
    };
}

fn _generateKeyFromName(
    name: String,
    extractable: bool,
    key_usages: []const []const u8,
    exec: *const Execution,
) !js.Promise {
    const frame = switch (exec.context.global) {
        .frame => |f| f,
        .worker => |w| w._worker._frame,
    };
    if (name.eql(comptime .wrap("X25519"))) {
        return X25519.init(extractable, key_usages, frame);
    }
    if (MLKEM.typeFromName(name.str())) |key_type| {
        const local = exec.context.local orelse return error.JsEntryIllegal;
        return local.resolvePromise(try MLKEM.generateKey(key_type, extractable, key_usages, exec));
    }

    {
        // Algorithms whose `generateKey` parameters are just `{name}` — Ed25519,
        // Ed448, X448. Validates usages so failure-path tests get the spec-mandated
        // error name; leaves real key generation to a future change.

        const allowed: []const []const u8 = blk: {
            const str = name.str();
            if (std.ascii.eqlIgnoreCase(str, "Ed25519") or std.ascii.eqlIgnoreCase(str, "Ed448")) {
                break :blk &.{ "sign", "verify" };
            }
            if (std.ascii.eqlIgnoreCase(str, "X448")) {
                break :blk &.{ "deriveKey", "deriveBits" };
            }
            return error.NotSupported;
        };

        for (key_usages) |usage| {
            var ok = false;
            for (allowed) |a| {
                if (std.mem.eql(u8, a, usage)) {
                    ok = true;
                    break;
                }
            }
            if (!ok) {
                return error.SyntaxError;
            }
        }

        if (key_usages.len == 0) {
            return error.SyntaxError;
        }
    }

    log.warn(.not_implemented, "generateKey", .{ .name = name });
    return error.NotSupported;
}

/// Exports a key: that is, it takes as input a CryptoKey object and gives you
/// the key in an external, portable format.
pub fn exportKey(
    _: *const SubtleCrypto,
    format: []const u8,
    key: *CryptoKey,
    exec: *const Execution,
) !js.Promise {
    if (!key.canExportKey()) {
        return exec.context.local.?.rejectPromise(.{ .dom_exception = .{ .err = error.InvalidAccessError } });
    }

    if (MLKEM.isKeyType(key._type)) {
        const expected = if (MLKEM.isPrivate(key)) "raw-seed" else "raw-public";
        if (std.mem.eql(u8, format, expected)) {
            return exec.context.local.?.resolvePromise(js.ArrayBuffer{ .values = key._key });
        }
        return exec.context.local.?.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } });
    }

    if (std.mem.eql(u8, format, "jwk")) {
        const local = exec.context.local.?;
        const jwk = exportJwk(key, exec) catch |err| return rejectWith(local, err);
        return local.resolvePromise(jwk);
    }

    if (key._type == .ec) {
        const local = exec.context.local.?;
        if (std.mem.eql(u8, format, "raw")) {
            if (key._vary.ec.private) return rejectWith(local, error.InvalidAccessError);
            return local.resolvePromise(js.ArrayBuffer{ .values = key._key });
        }
        if (std.mem.eql(u8, format, "spki") or std.mem.eql(u8, format, "pkcs8")) {
            const der = EC.exportDer(key, format, exec) catch |err| return rejectWith(local, err);
            return local.resolvePromise(js.ArrayBuffer{ .values = der });
        }
    }

    if (std.mem.eql(u8, format, "raw")) {
        return exec.context.local.?.resolvePromise(js.ArrayBuffer{ .values = key._key });
    }

    const is_unsupported = std.mem.eql(u8, format, "pkcs8") or
        std.mem.eql(u8, format, "spki");

    if (is_unsupported) {
        return exec.context.local.?.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } });
    }

    return exec.context.local.?.rejectPromise(.{ .type_error = "invalid format" });
}

/// Only the members the key has, as the JWK export steps require.
fn exportJwk(key: *const CryptoKey, exec: *const Execution) !js.Object {
    const local = exec.context.local.?;
    const jwk = local.newObject();
    const arena = exec.call_arena;
    switch (key._type) {
        .aes, .hmac => {
            _ = try jwk.set("kty", "oct", .{});
            _ = try jwk.set("k", try common.base64Encode(arena, key._key), .{});
            const alg: []const u8 = if (key._type == .aes)
                try std.fmt.allocPrint(arena, "A{d}GCM", .{key._key.len * 8})
            else
                HMAC.jwkAlgorithm(key) orelse return error.NotSupported;
            _ = try jwk.set("alg", alg, .{});
        },
        .ec => {
            const info = key._vary.ec;
            const size = info.curve.size();
            const point = EC.publicPoint(key);
            _ = try jwk.set("kty", "EC", .{});
            _ = try jwk.set("crv", info.curve.label(), .{});
            _ = try jwk.set("x", try common.base64Encode(arena, point[1..][0..size]), .{});
            _ = try jwk.set("y", try common.base64Encode(arena, point[1 + size ..][0..size]), .{});
            if (info.private) _ = try jwk.set("d", try common.base64Encode(arena, key._key[0..size]), .{});
        },
        else => return error.NotSupported,
    }
    _ = try jwk.set("ext", key._extractable, .{});
    _ = try jwk.set("key_ops", try key.getUsages(exec), .{});
    return jwk;
}

fn deriveRaw(algo: algorithm.Derive, base_key: *const CryptoKey, length: ?u32, usage_ok: bool, exec: *const Execution) ![]const u8 {
    return switch (algo) {
        .pbkdf2 => |params| KDF.pbkdf2(base_key, params, length, usage_ok, exec),
        .hkdf => |params| KDF.hkdf(base_key, params, length, usage_ok, exec),
        .ecdh_or_x25519 => |params| blk: {
            if (std.ascii.eqlIgnoreCase(params.name, "ECDH")) break :blk try EC.deriveRaw(base_key, params.public, length, usage_ok, exec);
            if (!std.ascii.eqlIgnoreCase(params.name, "X25519")) return error.NotSupported;
            const frame = switch (exec.context.global) {
                .frame => |f| f,
                .worker => |w| w._worker._frame,
            };
            const result = try X25519.deriveRaw(base_key, params.public, length orelse 256, usage_ok, frame);
            break :blk result.values;
        },
    };
}

/// Derive bits from an existing key, checking its operation-specific usage.
pub fn deriveBits(
    _: *const SubtleCrypto,
    algo: algorithm.Derive,
    base_key: *const CryptoKey,
    length: ?u32,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    const result = deriveRaw(algo, base_key, length, base_key.canDeriveBits(), exec) catch |err| {
        return local.rejectPromise(.{ .dom_exception = .{ .err = err } });
    };
    return local.resolvePromise(js.ArrayBuffer{ .values = result });
}

/// Reuse the validated AES/HMAC import paths for a derived secret.
pub fn deriveKey(
    _: *const SubtleCrypto,
    algo: algorithm.Derive,
    base_key: *const CryptoKey,
    target: algorithm.Init,
    extractable: bool,
    key_usages: []const []const u8,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    if (!base_key.canDeriveKey()) return local.rejectPromise(.{ .dom_exception = .{ .err = error.InvalidAccessError } });
    const length: u32 = switch (target) {
        .aes_key_gen => |params| blk: {
            if (!std.ascii.eqlIgnoreCase(params.name, "AES-GCM")) return local.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } });
            AES.validate(params, key_usages) catch |err| return local.rejectPromise(.{ .dom_exception = .{ .err = err } });
            break :blk params.length;
        },
        .hmac_key_gen => |params| blk: {
            if (!std.ascii.eqlIgnoreCase(params.name, "HMAC")) return local.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } });
            const hash_name = switch (params.hash) {
                .string => |s| s,
                .object => |o| o.name,
            };
            const hash_digest = crypto.findDigest(hash_name) catch return local.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } });
            const bits = params.length orelse crypto.EVP_MD_block_size(hash_digest) * 8;
            if (bits == 0 or bits % 8 != 0 or bits > std.math.maxInt(u32)) return local.rejectPromise(.{ .dom_exception = .{ .err = error.OperationError } });
            break :blk @intCast(bits);
        },
        else => return local.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } }),
    };
    const raw = deriveRaw(algo, base_key, length, true, exec) catch |err| {
        return local.rejectPromise(.{ .dom_exception = .{ .err = err } });
    };
    return switch (target) {
        .aes_key_gen => |params| AES.importKey(params, raw, extractable, key_usages, exec),
        .hmac_key_gen => |params| HMAC.importKey(params, raw, extractable, key_usages, exec),
        else => unreachable,
    };
}

/// Generate a digital signature.
pub fn sign(
    _: *const SubtleCrypto,
    /// https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/sign#algorithm
    algo: algorithm.Sign,
    key: *CryptoKey,
    data: []const u8, // ArrayBuffer.
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    return switch (key._type) {
        // Call sign for HMAC.
        .hmac => return HMAC.sign(algo, key, data, exec),
        .ec => {
            const hash = ecdsaHash(algo) catch |err| return rejectWith(local, err);
            const signature = EC.sign(key, hash, data, exec) catch |err| return rejectWith(local, err);
            return local.resolvePromise(js.ArrayBuffer{ .values = signature });
        },
        else => {
            log.warn(.not_implemented, "SubtleCrypto.sign", .{ .key_type = key._type });
            return local.rejectPromise(.{ .dom_exception = .{ .err = error.InvalidAccessError } });
        },
    };
}

/// Verify a digital signature.
pub fn verify(
    _: *const SubtleCrypto,
    algo: algorithm.Sign,
    key: *const CryptoKey,
    signature: []const u8, // ArrayBuffer.
    data: []const u8, // ArrayBuffer.
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    return switch (key._type) {
        .hmac => if (algo.isHMAC())
            HMAC.verify(key, signature, data, exec)
        else
            local.rejectPromise(.{ .dom_exception = .{ .err = error.InvalidAccessError } }),
        .ec => {
            const hash = ecdsaHash(algo) catch |err| return rejectWith(local, err);
            const valid = EC.verify(key, hash, signature, data) catch |err| return rejectWith(local, err);
            return local.resolvePromise(valid);
        },
        else => local.rejectPromise(.{ .dom_exception = .{ .err = error.InvalidAccessError } }),
    };
}

fn ecdsaHash(algo: algorithm.Sign) !algorithm.Derive.Hash {
    const object = switch (algo) {
        .object => |value| value,
        .string => return error.InvalidAccessError,
    };
    if (!std.ascii.eqlIgnoreCase(object.name, "ECDSA")) return error.InvalidAccessError;
    return object.hash orelse error.NotSupported;
}

/// Imports a key from external format.
pub fn importKey(
    _: *const SubtleCrypto,
    format: []const u8,
    key_data: KeyData,
    algo: algorithm.Init,
    extractable: bool,
    key_usages: []const []const u8,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;

    const algorithm_name: ?[]const u8 = switch (algo) {
        .name => |name| (try name.toSSO(false)).str(),
        .object => |object| (try object.name.toSSO(false)).str(),
        else => null,
    };
    if (algorithm_name) |name| {
        if (MLKEM.typeFromName(name)) |key_type| {
            const bytes = switch (key_data) {
                .bytes => |value| value,
                else => return local.rejectPromise(.{ .type_error = "raw keyData must be a BufferSource" }),
            };
            const key = MLKEM.importKey(key_type, format, bytes, extractable, key_usages, exec) catch |err| {
                return rejectWith(local, err);
            };
            return local.resolvePromise(key);
        }
    }

    if (std.mem.eql(u8, format, "jwk")) {
        const jwk = switch (key_data) {
            .jwk => |value| value,
            else => return local.rejectPromise(.{ .type_error = "JWK keyData must be an object" }),
        };
        switch (algo) {
            .hmac_key_gen => |params| {
                const k = jwk.k orelse return rejectWith(local, error.DataError);
                return HMAC.importJwk(params, jwk.kty, k, jwk.alg, jwk.ext, jwk.key_ops, extractable, key_usages, exec);
            },
            .ec_key_gen => |params| {
                const key = EC.importJwk(params, .{
                    .kty = jwk.kty,
                    .crv = jwk.crv,
                    .x = jwk.x,
                    .y = jwk.y,
                    .d = jwk.d,
                    .ext = jwk.ext,
                    .key_ops = jwk.key_ops,
                }, extractable, key_usages, exec) catch |err| return rejectWith(local, err);
                return local.resolvePromise(key);
            },
            else => {},
        }
        // AES keys are the raw "k" bytes under any of the import paths.
        const raw_key = decodeOctJwk(jwk, extractable, key_usages, exec) catch |err| return rejectWith(local, err);
        return switch (algo) {
            .aes_key_gen => |params| AES.importKey(params, raw_key, extractable, key_usages, exec),
            .name => |name| importNamedRaw(try name.toSSO(false), raw_key, extractable, key_usages, exec),
            .object => |object| importNamedRaw(try object.name.toSSO(false), raw_key, extractable, key_usages, exec),
            else => local.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } }),
        };
    }

    const raw = switch (key_data) {
        .bytes => |bytes| bytes,
        else => return local.rejectPromise(.{ .type_error = "raw keyData must be a BufferSource" }),
    };

    if (algo == .ec_key_gen) {
        if (!std.mem.eql(u8, format, "raw") and !std.mem.eql(u8, format, "spki") and !std.mem.eql(u8, format, "pkcs8")) {
            return local.rejectPromise(.{ .type_error = "invalid format" });
        }
        const key = EC.importKey(algo.ec_key_gen, format, raw, extractable, key_usages, exec) catch |err| return rejectWith(local, err);
        return local.resolvePromise(key);
    }

    if (!std.mem.eql(u8, format, "raw")) {
        const is_unsupported = std.mem.eql(u8, format, "pkcs8") or
            std.mem.eql(u8, format, "spki") or std.mem.eql(u8, format, "jwk");
        if (is_unsupported) {
            return local.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } });
        }
        return local.rejectPromise(.{ .type_error = "invalid format" });
    }

    return switch (algo) {
        .aes_key_gen => |params| AES.importKey(params, raw, extractable, key_usages, exec),
        .hmac_key_gen => |params| HMAC.importKey(params, raw, extractable, key_usages, exec),
        .name => |name| importNamedRaw(try name.toSSO(false), raw, extractable, key_usages, exec),
        .object => |object| importNamedRaw(try object.name.toSSO(false), raw, extractable, key_usages, exec),
        else => local.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } }),
    };
}

fn decodeOctJwk(jwk: JsonWebKey, extractable: bool, key_usages: []const []const u8, exec: *const Execution) ![]const u8 {
    if (!std.mem.eql(u8, jwk.kty, "oct")) return error.DataError;
    if (extractable and jwk.ext == false) return error.DataError;
    try common.checkKeyOps(jwk.key_ops, key_usages);
    const raw = try common.base64Decode(exec.call_arena, jwk.k orelse return error.DataError);
    if (jwk.alg) |alg| {
        var expected: [8]u8 = undefined;
        const name = std.fmt.bufPrint(&expected, "A{d}GCM", .{raw.len * 8}) catch return error.DataError;
        if (!std.mem.eql(u8, alg, name)) return error.DataError;
    }
    return raw;
}

fn importNamedRaw(name: String, raw: []const u8, extractable: bool, key_usages: []const []const u8, exec: *const Execution) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    const key = createNamedRaw(name.str(), raw, extractable, key_usages, exec) catch |err| {
        return rejectWith(local, err);
    };
    return local.resolvePromise(key);
}

/// Keys imported from raw bytes by an algorithm that takes only a name.
fn createNamedRaw(name: []const u8, raw: []const u8, extractable: bool, key_usages: []const []const u8, exec: *const Execution) !*CryptoKey {
    if (std.ascii.eqlIgnoreCase(name, "AES-GCM")) {
        if (raw.len != 16 and raw.len != 24 and raw.len != 32) return error.DataError;
        return AES.createKey(.{ .name = "AES-GCM", .length = @intCast(raw.len * 8) }, raw, extractable, key_usages, exec);
    }
    const typ: CryptoKey.Type = blk: {
        if (std.ascii.eqlIgnoreCase(name, "PBKDF2")) break :blk .pbkdf2;
        if (std.ascii.eqlIgnoreCase(name, "HKDF")) break :blk .hkdf;
        return error.NotSupported;
    };
    if (extractable or key_usages.len == 0) return error.SyntaxError;
    var mask: u16 = 0;
    for (key_usages) |usage| {
        if (std.mem.eql(u8, usage, "deriveBits")) {
            mask |= CryptoKey.Usages.deriveBits;
        } else if (std.mem.eql(u8, usage, "deriveKey")) {
            mask |= CryptoKey.Usages.deriveKey;
        } else {
            return error.SyntaxError;
        }
    }
    return exec._factory.create(CryptoKey{
        ._type = typ,
        ._extractable = false,
        ._usages = mask,
        ._key = try exec.arena.dupe(u8, raw),
        ._vary = .{ .kdf = {} },
    });
}

fn rejectWith(local: *const js.Local, err: anyerror) !js.Promise {
    if (err == error.OutOfMemory) return error.OutOfMemory;
    return local.rejectPromise(.{ .dom_exception = .{ .err = err } });
}

/// The key a shared secret becomes under `target`.
fn createSharedKey(target: algorithm.Init, secret: []const u8, extractable: bool, key_usages: []const []const u8, exec: *const Execution) !*CryptoKey {
    return switch (target) {
        .aes_key_gen => |params| AES.createKey(params, secret, extractable, key_usages, exec),
        .hmac_key_gen => |params| HMAC.createKey(params, secret, extractable, key_usages, exec),
        .name => |name| createNamedRaw((try name.toSSO(false)).str(), secret, extractable, key_usages, exec),
        .object => |object| createNamedRaw((try object.name.toSSO(false)).str(), secret, extractable, key_usages, exec),
        else => error.NotSupported,
    };
}

/// The operation's algorithm must name the algorithm of the key.
fn checkKem(algo: algorithm.Sign, key: *const CryptoKey, usage: u16) !void {
    const name = switch (algo) {
        .string => |value| value,
        .object => |object| object.name,
    };
    const key_type = MLKEM.typeFromName(name) orelse return error.NotSupported;
    if (key._type != key_type or key._usages & usage == 0) return error.InvalidAccessError;
}

const EncapsulatedBits = struct {
    sharedKey: js.ArrayBuffer,
    ciphertext: js.ArrayBuffer,
};

const EncapsulatedKey = struct {
    sharedKey: *CryptoKey,
    ciphertext: js.ArrayBuffer,
};

pub fn encapsulateBits(
    _: *const SubtleCrypto,
    algo: algorithm.Sign,
    key: *const CryptoKey,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    checkKem(algo, key, CryptoKey.Usages.encapsulateBits) catch |err| return rejectWith(local, err);
    const result = MLKEM.encapsulate(key, exec) catch |err| return rejectWith(local, err);
    return local.resolvePromise(EncapsulatedBits{
        .sharedKey = .{ .values = &result.secret },
        .ciphertext = .{ .values = result.ciphertext },
    });
}

pub fn encapsulateKey(
    _: *const SubtleCrypto,
    algo: algorithm.Sign,
    key: *const CryptoKey,
    shared_key_algorithm: algorithm.Init,
    extractable: bool,
    key_usages: []const []const u8,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    checkKem(algo, key, CryptoKey.Usages.encapsulateKey) catch |err| return rejectWith(local, err);
    var result = MLKEM.encapsulate(key, exec) catch |err| return rejectWith(local, err);
    defer std.crypto.secureZero(u8, &result.secret);
    const shared = createSharedKey(shared_key_algorithm, &result.secret, extractable, key_usages, exec) catch |err| {
        return rejectWith(local, err);
    };
    return local.resolvePromise(EncapsulatedKey{
        .sharedKey = shared,
        .ciphertext = .{ .values = result.ciphertext },
    });
}

pub fn decapsulateBits(
    _: *const SubtleCrypto,
    algo: algorithm.Sign,
    key: *const CryptoKey,
    ciphertext: []const u8,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    checkKem(algo, key, CryptoKey.Usages.decapsulateBits) catch |err| return rejectWith(local, err);
    const secret = MLKEM.decapsulate(key, ciphertext) catch |err| return rejectWith(local, err);
    return local.resolvePromise(js.ArrayBuffer{ .values = &secret });
}

pub fn decapsulateKey(
    _: *const SubtleCrypto,
    algo: algorithm.Sign,
    key: *const CryptoKey,
    ciphertext: []const u8,
    shared_key_algorithm: algorithm.Init,
    extractable: bool,
    key_usages: []const []const u8,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    checkKem(algo, key, CryptoKey.Usages.decapsulateKey) catch |err| return rejectWith(local, err);
    var secret = MLKEM.decapsulate(key, ciphertext) catch |err| return rejectWith(local, err);
    defer std.crypto.secureZero(u8, &secret);
    const shared = createSharedKey(shared_key_algorithm, &secret, extractable, key_usages, exec) catch |err| {
        return rejectWith(local, err);
    };
    return local.resolvePromise(shared);
}

pub fn getPublicKey(
    _: *const SubtleCrypto,
    key: *const CryptoKey,
    key_usages: []const []const u8,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    const public = derivePublicKey(key, key_usages, exec) catch |err| return rejectWith(local, err);
    return local.resolvePromise(public);
}

fn derivePublicKey(key: *const CryptoKey, key_usages: []const []const u8, exec: *const Execution) !*CryptoKey {
    switch (key._type) {
        .ml_kem_768, .ml_kem_1024 => {
            if (!MLKEM.isPrivate(key)) return error.InvalidAccessError;
            return MLKEM.publicKey(key, key_usages, exec);
        },
        .x25519 => {
            // Only the private half of a pair carries usages.
            if (key._usages == 0) return error.InvalidAccessError;
            if (key_usages.len != 0) return error.SyntaxError;
            var value: [32]u8 = undefined;
            c.X25519_public_from_private(&value, key._key[0..32]);
            const pkey = crypto.EVP_PKEY_new_raw_public_key(crypto.EVP_PKEY_X25519, null, &value, value.len) orelse return error.OutOfMemory;
            return exec._factory.create(CryptoKey{
                ._type = .x25519,
                ._extractable = true,
                ._usages = 0,
                ._key = try exec.arena.dupe(u8, &value),
                ._vary = .{ .pkey = pkey },
            });
        },
        .ec => {
            const info = key._vary.ec;
            if (!info.private) return error.InvalidAccessError;

            return EC.importKey(
                .{ .name = info.name(), .namedCurve = info.curve.label() },
                "raw",
                EC.publicPoint(key),
                true,
                key_usages,
                exec,
            );
        },
        .rsa => return error.NotSupported,
        .hmac, .aes, .pbkdf2, .hkdf => return error.InvalidAccessError,
    }
}

/// Reports what this implementation can actually carry out.
pub fn supports(operation: []const u8, algo: js.Value, extra: ?js.Value) !bool {
    return support.supports(operation, algo, extra);
}

/// Encrypts data with the given key.
pub fn encrypt(
    _: *const SubtleCrypto,
    algo: algorithm.Encrypt,
    key: *CryptoKey,
    data: []const u8,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    return switch (key._type) {
        .aes => AES.encrypt(algo, key, data, exec),
        else => {
            log.warn(.not_implemented, "SubtleCrypto.encrypt", .{ .key_type = key._type });
            return local.rejectPromise(.{ .dom_exception = .{ .err = error.InvalidAccessError } });
        },
    };
}

pub fn decrypt(
    _: *const SubtleCrypto,
    algo: algorithm.Encrypt,
    key: *CryptoKey,
    data: []const u8,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    return switch (key._type) {
        .aes => AES.decrypt(algo, key, data, exec),
        else => local.rejectPromise(.{ .dom_exception = .{ .err = error.InvalidAccessError } }),
    };
}

/// Raw symmetric key wrapping using authenticated AES-GCM.
pub fn wrapKey(
    _: *const SubtleCrypto,
    format: []const u8,
    key: *const CryptoKey,
    wrapping_key: *const CryptoKey,
    wrap_algorithm: algorithm.Encrypt,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    if (!key.canExportKey()) return local.rejectPromise(.{ .dom_exception = .{ .err = error.InvalidAccessError } });
    if (!std.mem.eql(u8, format, "raw") or (key._type != .aes and key._type != .hmac)) {
        return local.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } });
    }
    const out = AES.wrapBytes(wrap_algorithm, wrapping_key, key._key, exec) catch |err| {
        return local.rejectPromise(.{ .dom_exception = .{ .err = err } });
    };
    return local.resolvePromise(js.ArrayBuffer{ .values = out });
}

pub fn unwrapKey(
    self: *const SubtleCrypto,
    format: []const u8,
    wrapped_key: []const u8,
    unwrapping_key: *const CryptoKey,
    unwrap_algorithm: algorithm.Encrypt,
    unwrapped_algorithm: algorithm.Init,
    extractable: bool,
    key_usages: []const []const u8,
    exec: *const Execution,
) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    if (!std.mem.eql(u8, format, "raw")) return local.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } });
    const raw = AES.unwrapBytes(unwrap_algorithm, unwrapping_key, wrapped_key, exec) catch |err| {
        return local.rejectPromise(.{ .dom_exception = .{ .err = err } });
    };
    // Authentication is complete. The supported import paths validate and
    // copy the bytes into the new CryptoKey's realm-owned storage.
    defer @memset(@constCast(raw), 0);
    return self.importKey(format, .{ .bytes = raw }, unwrapped_algorithm, extractable, key_usages, exec);
}

/// Generates a digest of the given data, using the specified hash function.
pub fn digest(_: *const SubtleCrypto, algo: []const u8, data: js.TypedArray(u8), exec: *const js.Execution) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;

    if (algo.len > 10) {
        return local.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } });
    }

    const normalized = std.ascii.upperString(exec.buf, algo);
    const digest_type = crypto.findDigest(normalized) catch {
        return local.rejectPromise(.{ .dom_exception = .{ .err = error.NotSupported } });
    };

    const bytes = data.values;
    const out = exec.buf[0..crypto.EVP_MAX_MD_SIZE];
    var out_size: c_uint = 0;
    const result = crypto.EVP_Digest(bytes.ptr, bytes.len, out, &out_size, digest_type, null);
    assert(result == 1, "SubtleCrypto.digest", .{ .algo = algo });

    return local.resolvePromise(js.ArrayBuffer{ .values = out[0..out_size] });
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(SubtleCrypto);

    pub const Meta = struct {
        pub const name = "SubtleCrypto";

        pub var class_id: bridge.ClassId = undefined;
        pub const prototype_chain = bridge.prototypeChain();
    };

    pub const generateKey = bridge.function(SubtleCrypto.generateKey, .{ .dom_exception = true });
    pub const importKey = bridge.function(SubtleCrypto.importKey, .{ .dom_exception = true });
    pub const exportKey = bridge.function(SubtleCrypto.exportKey, .{ .dom_exception = true });
    pub const encrypt = bridge.function(SubtleCrypto.encrypt, .{ .dom_exception = true });
    pub const decrypt = bridge.function(SubtleCrypto.decrypt, .{ .dom_exception = true });
    pub const sign = bridge.function(SubtleCrypto.sign, .{ .dom_exception = true });
    pub const verify = bridge.function(SubtleCrypto.verify, .{ .dom_exception = true });
    pub const deriveBits = bridge.function(SubtleCrypto.deriveBits, .{ .dom_exception = true, .length = 2 });
    pub const deriveKey = bridge.function(SubtleCrypto.deriveKey, .{ .dom_exception = true });
    pub const wrapKey = bridge.function(SubtleCrypto.wrapKey, .{ .dom_exception = true });
    pub const unwrapKey = bridge.function(SubtleCrypto.unwrapKey, .{ .dom_exception = true });
    pub const digest = bridge.function(SubtleCrypto.digest, .{ .dom_exception = true });
    pub const encapsulateBits = bridge.function(SubtleCrypto.encapsulateBits, .{ .dom_exception = true });
    pub const encapsulateKey = bridge.function(SubtleCrypto.encapsulateKey, .{ .dom_exception = true });
    pub const decapsulateBits = bridge.function(SubtleCrypto.decapsulateBits, .{ .dom_exception = true });
    pub const decapsulateKey = bridge.function(SubtleCrypto.decapsulateKey, .{ .dom_exception = true });
    pub const getPublicKey = bridge.function(SubtleCrypto.getPublicKey, .{ .dom_exception = true });
    pub const supports = bridge.function(SubtleCrypto.supports, .{ .static = true, .length = 2 });
};

test "SubtleCrypto: ML-KEM, getPublicKey and supports" {
    try @import("../../../../testing/testing.zig").htmlRunner("regression/subtle_crypto_kem.html", .{});
}

test "Web API conformance" {
    try @import("../../../../testing/testing.zig").htmlRunner("regression/web_api_conformance.html", .{});
}
