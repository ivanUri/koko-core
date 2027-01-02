//! `SubtleCrypto.supports()`. Kept as a table of what the implementation does,
//! not of what the specification defines; update it with the operations.

const std = @import("std");
const js = @import("../../../js/js.zig");
const MLKEM = @import("../crypto/MLKEM.zig");

const Algorithm = enum { sha, hmac, aes_gcm, pbkdf2, hkdf, x25519, ml_kem, ecdsa, ecdh };

const Operation = enum {
    digest,
    generateKey,
    importKey,
    exportKey,
    sign,
    verify,
    encrypt,
    decrypt,
    deriveBits,
    deriveKey,
    wrapKey,
    unwrapKey,
    encapsulateBits,
    encapsulateKey,
    decapsulateBits,
    decapsulateKey,
    getPublicKey,
};

fn classify(name: []const u8) ?Algorithm {
    if (MLKEM.typeFromName(name) != null) return .ml_kem;
    const names = [_]struct { []const u8, Algorithm }{
        .{ "SHA-1", .sha },     .{ "SHA-256", .sha }, .{ "SHA-384", .sha },
        .{ "SHA-512", .sha },   .{ "HMAC", .hmac },   .{ "AES-GCM", .aes_gcm },
        .{ "PBKDF2", .pbkdf2 }, .{ "HKDF", .hkdf },   .{ "X25519", .x25519 },
        .{ "ECDSA", .ecdsa },   .{ "ECDH", .ecdh },
    };
    for (names) |entry| {
        if (std.ascii.eqlIgnoreCase(name, entry[0])) return entry[1];
    }
    return null;
}

const Identifier = struct {
    algorithm: Algorithm,
    /// Null when the identifier was a bare string.
    object: ?js.Object,

    fn has(self: Identifier, member: []const u8) !bool {
        const object = self.object orelse return false;
        return !(try object.get(member)).isUndefined();
    }

    fn hasAll(self: Identifier, members: []const []const u8) !bool {
        for (members) |member| {
            if (!try self.has(member)) return false;
        }
        return true;
    }
};

fn identify(value: js.Value) !?Identifier {
    if (value.isString()) |name| {
        return .{ .algorithm = classify((try name.toSSO(false)).str()) orelse return null, .object = null };
    }
    if (!value.isObject()) return null;
    const object = value.toObject();
    const name = (try object.get("name")).isString() orelse return null;
    return .{ .algorithm = classify((try name.toSSO(false)).str()) orelse return null, .object = object };
}

/// Whether `operation` works with `id`, including the parameters it needs.
fn works(operation: Operation, id: Identifier) !bool {
    return switch (operation) {
        .digest => id.algorithm == .sha,
        .generateKey => switch (id.algorithm) {
            .hmac => id.has("hash"),
            .aes_gcm => id.has("length"),
            .x25519, .ml_kem => true,
            .ecdsa, .ecdh => id.has("namedCurve"),
            else => false,
        },
        .importKey => switch (id.algorithm) {
            .hmac => id.has("hash"),
            .aes_gcm, .pbkdf2, .hkdf, .ml_kem => true,
            .ecdsa, .ecdh => id.has("namedCurve"),
            else => false,
        },
        .exportKey => switch (id.algorithm) {
            .hmac, .aes_gcm, .x25519, .ml_kem, .ecdsa, .ecdh => true,
            else => false,
        },
        .sign, .verify => id.algorithm == .hmac or (id.algorithm == .ecdsa and try id.has("hash")),
        .encrypt, .decrypt, .wrapKey, .unwrapKey => id.algorithm == .aes_gcm and try id.has("iv"),
        .deriveBits, .deriveKey => switch (id.algorithm) {
            .pbkdf2 => id.hasAll(&.{ "hash", "salt", "iterations" }),
            .hkdf => id.hasAll(&.{ "hash", "salt", "info" }),
            .x25519, .ecdh => id.has("public"),
            else => false,
        },
        .encapsulateBits, .encapsulateKey, .decapsulateBits, .decapsulateKey => id.algorithm == .ml_kem,
        .getPublicKey => id.algorithm == .x25519 or id.algorithm == .ml_kem or id.algorithm == .ecdsa or id.algorithm == .ecdh,
    };
}

pub fn supports(operation_name: []const u8, value: js.Value, extra: ?js.Value) !bool {
    const operation = std.meta.stringToEnum(Operation, operation_name) orelse return false;
    const id = try identify(value) orelse return false;
    if (!try works(operation, id)) return false;

    const argument = extra orelse return true;
    if (argument.isNullOrUndefined()) return true;
    switch (operation) {
        // The third argument is the requested length in bits.
        .deriveBits => {
            if (!argument.isNumber()) return false;
            const length = try argument.toF64();
            if (length < 0 or @mod(length, 8) != 0) return false;
            return id.algorithm != .x25519 or length <= 256;
        },
        // The third argument names what the result becomes.
        .deriveKey, .encapsulateKey, .decapsulateKey, .unwrapKey => {
            const target = try identify(argument) orelse return false;
            return switch (target.algorithm) {
                .hmac => target.has("hash"),
                .aes_gcm => operation != .deriveKey or try target.has("length"),
                .pbkdf2, .hkdf => operation == .encapsulateKey or operation == .decapsulateKey,
                else => false,
            };
        },
        else => return true,
    }
}
