//! ECDSA and ECDH over the NIST curves.
//!
//! A CryptoKey holds only the raw material: the uncompressed point, preceded by
//! the private scalar for private keys. An EC_KEY is rebuilt for each
//! operation, so keys own no BoringSSL objects and serialize as bytes.

const std = @import("std");
const c = @import("c_openssl");
const crypto = @import("../../../../support/sys/libcrypto.zig");
const js = @import("../../../js/js.zig");
const Execution = js.Execution;

const CryptoKey = @import("../webcrypto/CryptoKey.zig");
const algorithm = @import("algorithm.zig");
const common = @import("common.zig");

pub const Curve = enum(u8) {
    p256,
    p384,
    p521,

    pub fn fromName(name: []const u8) error{NotSupported}!Curve {
        if (std.mem.eql(u8, name, "P-256")) return .p256;
        if (std.mem.eql(u8, name, "P-384")) return .p384;
        if (std.mem.eql(u8, name, "P-521")) return .p521;
        return error.NotSupported;
    }

    pub fn label(self: Curve) []const u8 {
        return switch (self) {
            .p256 => "P-256",
            .p384 => "P-384",
            .p521 => "P-521",
        };
    }

    /// Bytes in one coordinate, and in the scalar.
    pub fn size(self: Curve) usize {
        return switch (self) {
            .p256 => 32,
            .p384 => 48,
            .p521 => 66,
        };
    }

    fn nid(self: Curve) c_int {
        return switch (self) {
            .p256 => c.NID_X9_62_prime256v1,
            .p384 => c.NID_secp384r1,
            .p521 => c.NID_secp521r1,
        };
    }
};

pub const Info = struct {
    curve: Curve,
    ecdh: bool,
    private: bool,

    pub fn name(self: Info) []const u8 {
        return if (self.ecdh) "ECDH" else "ECDSA";
    }
};

const max_size = 66;
const max_point = 1 + 2 * max_size;

pub fn isName(name: []const u8) bool {
    return std.ascii.eqlIgnoreCase(name, "ECDSA") or std.ascii.eqlIgnoreCase(name, "ECDH");
}

fn isEcdh(name: []const u8) error{NotSupported}!bool {
    if (std.ascii.eqlIgnoreCase(name, "ECDSA")) return false;
    if (std.ascii.eqlIgnoreCase(name, "ECDH")) return true;
    return error.NotSupported;
}

fn allowedUsages(ecdh: bool, private: bool) []const []const u8 {
    if (ecdh) return if (private) &.{ "deriveKey", "deriveBits" } else &.{};
    return if (private) &.{"sign"} else &.{"verify"};
}

pub fn publicPoint(key: *const CryptoKey) []const u8 {
    const info = key._vary.ec;
    return if (info.private) key._key[info.curve.size()..] else key._key;
}

fn load(curve: Curve, point: []const u8, scalar: ?[]const u8) !*c.EC_KEY {
    const ec = c.EC_KEY_new_by_curve_name(curve.nid()) orelse return error.OutOfMemory;
    errdefer c.EC_KEY_free(ec);
    const group = c.EC_KEY_get0_group(ec);
    const public = c.EC_POINT_new(group) orelse return error.OutOfMemory;
    defer c.EC_POINT_free(public);
    if (point.len == 0 or c.EC_POINT_oct2point(group, public, point.ptr, point.len, null) != 1) return error.DataError;
    if (c.EC_KEY_set_public_key(ec, public) != 1) return error.DataError;
    if (scalar) |bytes| {
        const number = c.BN_bin2bn(bytes.ptr, bytes.len, null) orelse return error.OutOfMemory;
        defer c.BN_free(number);
        if (c.EC_KEY_set_private_key(ec, number) != 1) return error.DataError;
    }
    // Rejects a scalar that does not belong to the point.
    if (c.EC_KEY_check_key(ec) != 1) return error.DataError;
    return ec;
}

fn loadKey(key: *const CryptoKey) !*c.EC_KEY {
    const info = key._vary.ec;
    return load(info.curve, publicPoint(key), if (info.private) key._key[0..info.curve.size()] else null);
}

fn writePoint(ec: *const c.EC_KEY, out: *[max_point]u8) ![]const u8 {
    const len = c.EC_POINT_point2oct(c.EC_KEY_get0_group(ec), c.EC_KEY_get0_public_key(ec), c.POINT_CONVERSION_UNCOMPRESSED, out, out.len, null);
    if (len == 0) return error.OperationError;
    return out[0..len];
}

fn create(info: Info, scalar: []const u8, point: []const u8, extractable: bool, usages: u16, exec: *const Execution) !*CryptoKey {
    const material = try std.mem.concat(exec.arena, u8, &.{ scalar, point });
    return exec._factory.create(CryptoKey{
        ._type = .ec,
        // Public keys are always extractable.
        ._extractable = extractable or !info.private,
        ._usages = usages,
        ._key = material,
        ._vary = .{ .ec = info },
    });
}

/// Stores the material of `ec`, which holds a private key iff `private`.
fn createFrom(ec: *const c.EC_KEY, info: Info, extractable: bool, usages: u16, exec: *const Execution) !*CryptoKey {
    var point_buffer: [max_point]u8 = undefined;
    const point = try writePoint(ec, &point_buffer);
    var scalar: [max_size]u8 = undefined;
    defer std.crypto.secureZero(u8, &scalar);
    const len = if (info.private) info.curve.size() else 0;
    if (info.private) {
        const number = c.EC_KEY_get0_private_key(ec) orelse return error.DataError;
        if (c.BN_bn2bin_padded(&scalar, len, number) != 1) return error.OperationError;
    }
    return create(info, scalar[0..len], point, extractable, usages, exec);
}

pub fn generateKey(
    params: algorithm.Init.EcKeyGen,
    extractable: bool,
    key_usages: []const []const u8,
    exec: *const Execution,
) !CryptoKey.Pair {
    const ecdh = try isEcdh(params.name);
    const curve = try Curve.fromName(params.namedCurve);

    const all: []const []const u8 = if (ecdh) &.{ "deriveKey", "deriveBits" } else &.{ "sign", "verify" };
    const mask = try common.usageMaskInner(all, key_usages, false);
    const private_mask = if (ecdh) mask else mask & CryptoKey.Usages.sign;
    const public_mask = if (ecdh) 0 else mask & CryptoKey.Usages.verify;
    if (private_mask == 0) return error.SyntaxError;

    const ec = c.EC_KEY_new_by_curve_name(curve.nid()) orelse return error.OutOfMemory;
    defer c.EC_KEY_free(ec);
    if (c.EC_KEY_generate_key(ec) != 1) return error.OperationError;

    const private = try createFrom(ec, .{ .curve = curve, .ecdh = ecdh, .private = true }, extractable, private_mask, exec);
    const public = try createFrom(ec, .{ .curve = curve, .ecdh = ecdh, .private = false }, true, public_mask, exec);
    return .{ .privateKey = private, .publicKey = public };
}

pub fn importKey(
    params: algorithm.Init.EcKeyGen,
    format: []const u8,
    bytes: []const u8,
    extractable: bool,
    key_usages: []const []const u8,
    exec: *const Execution,
) !*CryptoKey {
    const ecdh = try isEcdh(params.name);
    const curve = try Curve.fromName(params.namedCurve);

    const private = std.mem.eql(u8, format, "pkcs8");
    const mask = try common.usageMaskInner(allowedUsages(ecdh, private), key_usages, private);
    const info: Info = .{ .curve = curve, .ecdh = ecdh, .private = private };

    if (std.mem.eql(u8, format, "raw")) {
        const ec = try load(curve, bytes, null);
        defer c.EC_KEY_free(ec);
        return createFrom(ec, info, extractable, mask, exec);
    }

    var cbs: c.CBS = undefined;
    c.CBS_init(&cbs, bytes.ptr, bytes.len);
    const parsed = (if (private) c.EVP_parse_private_key(&cbs) else c.EVP_parse_public_key(&cbs)) orelse return error.DataError;
    defer c.EVP_PKEY_free(parsed);
    if (c.CBS_len(&cbs) != 0) return error.DataError;
    const ec = c.EVP_PKEY_get0_EC_KEY(parsed) orelse return error.DataError;
    if (c.EC_GROUP_get_curve_name(c.EC_KEY_get0_group(ec)) != curve.nid()) return error.DataError;
    return createFrom(ec, info, extractable, mask, exec);
}

pub const Jwk = struct {
    kty: []const u8,
    crv: ?[]const u8,
    x: ?[]const u8,
    y: ?[]const u8,
    d: ?[]const u8,
    ext: ?bool,
    key_ops: ?[]const []const u8,
};

pub fn importJwk(
    params: algorithm.Init.EcKeyGen,
    jwk: Jwk,
    extractable: bool,
    key_usages: []const []const u8,
    exec: *const Execution,
) !*CryptoKey {
    const ecdh = try isEcdh(params.name);
    const curve = try Curve.fromName(params.namedCurve);
    const private = jwk.d != null;
    const mask = try common.usageMaskInner(allowedUsages(ecdh, private), key_usages, private);

    if (!std.mem.eql(u8, jwk.kty, "EC")) return error.DataError;
    if (!std.mem.eql(u8, jwk.crv orelse return error.DataError, curve.label())) return error.DataError;
    if (extractable and jwk.ext == false) return error.DataError;
    try common.checkKeyOps(jwk.key_ops, key_usages);

    const size = curve.size();
    const x = try common.base64Decode(exec.call_arena, jwk.x orelse return error.DataError);
    const y = try common.base64Decode(exec.call_arena, jwk.y orelse return error.DataError);
    if (x.len != size or y.len != size) return error.DataError;
    const point = try std.mem.concat(exec.call_arena, u8, &.{ &.{0x04}, x, y });
    const scalar: ?[]const u8 = if (jwk.d) |d| try common.base64Decode(exec.call_arena, d) else null;
    if (scalar) |s| if (s.len != size) return error.DataError;

    const ec = try load(curve, point, scalar);
    defer c.EC_KEY_free(ec);
    return createFrom(ec, .{ .curve = curve, .ecdh = ecdh, .private = private }, extractable, mask, exec);
}

/// DER export: "spki" for public keys and "pkcs8" for private ones.
pub fn exportDer(key: *const CryptoKey, format: []const u8, exec: *const Execution) ![]const u8 {
    const private = key._vary.ec.private;
    if (!std.mem.eql(u8, format, if (private) "pkcs8" else "spki")) return error.InvalidAccessError;

    const ec = try loadKey(key);
    defer c.EC_KEY_free(ec);
    const pkey = c.EVP_PKEY_new() orelse return error.OutOfMemory;
    defer c.EVP_PKEY_free(pkey);
    if (c.EVP_PKEY_set1_EC_KEY(pkey, ec) != 1) return error.OperationError;

    // CBB is opaque to translate-c, so the X.509 encoders are used instead.
    var data: [*c]u8 = null;
    const len = if (private) blk: {
        const info = c.EVP_PKEY2PKCS8(pkey) orelse return error.OperationError;
        defer c.PKCS8_PRIV_KEY_INFO_free(info);
        break :blk c.i2d_PKCS8_PRIV_KEY_INFO(info, &data);
    } else c.i2d_PUBKEY(pkey, &data);
    if (len <= 0) return error.OperationError;
    defer c.OPENSSL_free(data);
    return exec.call_arena.dupe(u8, data[0..@intCast(len)]);
}

fn digest(hash: algorithm.Derive.Hash, data: []const u8, out: *[64]u8) ![]const u8 {
    const md = crypto.findDigest(hash.name()) catch return error.NotSupported;
    var len: c_uint = 0;
    if (c.EVP_Digest(data.ptr, data.len, out, &len, @ptrCast(md), null) != 1) return error.OperationError;
    return out[0..len];
}

/// The signature is r and s, each padded to the coordinate size.
pub fn sign(key: *const CryptoKey, hash: algorithm.Derive.Hash, data: []const u8, exec: *const Execution) ![]const u8 {
    const info = key._vary.ec;
    if (info.ecdh or !info.private or !key.canSign()) return error.InvalidAccessError;
    var hashed: [64]u8 = undefined;
    const message = try digest(hash, data, &hashed);

    const ec = try loadKey(key);
    defer c.EC_KEY_free(ec);
    const signature = c.ECDSA_do_sign(message.ptr, message.len, ec) orelse return error.OperationError;
    defer c.ECDSA_SIG_free(signature);

    const size = info.curve.size();
    const out = try exec.call_arena.alloc(u8, 2 * size);
    if (c.BN_bn2bin_padded(out.ptr, size, c.ECDSA_SIG_get0_r(signature)) != 1 or
        c.BN_bn2bin_padded(out.ptr + size, size, c.ECDSA_SIG_get0_s(signature)) != 1) return error.OperationError;
    return out;
}

pub fn verify(key: *const CryptoKey, hash: algorithm.Derive.Hash, signature: []const u8, data: []const u8) !bool {
    const info = key._vary.ec;
    if (info.ecdh or info.private or !key.canVerify()) return error.InvalidAccessError;
    var hashed: [64]u8 = undefined;
    const message = try digest(hash, data, &hashed);
    const size = info.curve.size();
    if (signature.len != 2 * size) return false;

    const ec = try loadKey(key);
    defer c.EC_KEY_free(ec);
    const parsed = c.ECDSA_SIG_new() orelse return error.OutOfMemory;
    defer c.ECDSA_SIG_free(parsed);
    const r = c.BN_bin2bn(signature.ptr, size, null) orelse return error.OutOfMemory;
    const s = c.BN_bin2bn(signature.ptr + size, size, null) orelse {
        c.BN_free(r);
        return error.OutOfMemory;
    };
    if (c.ECDSA_SIG_set0(parsed, r, s) != 1) {
        c.BN_free(r);
        c.BN_free(s);
        return error.OperationError;
    }
    return c.ECDSA_do_verify(message.ptr, message.len, parsed, ec) == 1;
}

/// The first `length_in_bits` of the shared x coordinate, or all of it.
pub fn deriveRaw(private: *const CryptoKey, public: *const CryptoKey, length_in_bits: ?u32, usage_ok: bool, exec: *const Execution) ![]const u8 {
    if (!usage_ok or private._type != .ec or public._type != .ec) return error.InvalidAccessError;
    const mine = private._vary.ec;
    const theirs = public._vary.ec;
    if (!mine.ecdh or !theirs.ecdh or !mine.private or theirs.private or mine.curve != theirs.curve) return error.InvalidAccessError;

    const size = mine.curve.size();
    const bits: usize = length_in_bits orelse size * 8;
    if (bits > size * 8) return error.OperationError;

    const own = try loadKey(private);
    defer c.EC_KEY_free(own);
    const peer = try loadKey(public);
    defer c.EC_KEY_free(peer);

    const secret = try exec.call_arena.alloc(u8, size);
    if (c.ECDH_compute_key(secret.ptr, size, c.EC_KEY_get0_public_key(peer), own, null) != size) return error.OperationError;
    const out = secret[0 .. (bits + 7) / 8];
    if (bits % 8 != 0) out[out.len - 1] &= @as(u8, 0xff) << @intCast(8 - bits % 8);
    return out;
}
