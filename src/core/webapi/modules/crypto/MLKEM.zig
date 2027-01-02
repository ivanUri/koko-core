//! ML-KEM-768 and ML-KEM-1024 key encapsulation (FIPS 203) on BoringSSL.
//! A private CryptoKey holds the 64 byte seed and a public one the encoded
//! key, so the two are told apart by length. Only the `raw-public` and
//! `raw-seed` formats are implemented.

const std = @import("std");
const c = @import("c_openssl");
const js = @import("../../../js/js.zig");
const Execution = js.Execution;
const CryptoKey = @import("../webcrypto/CryptoKey.zig");
const common = @import("common.zig");

/// Room for a BoringSSL `CBB`, which translate-c leaves opaque (bit fields).
/// It takes 48 bytes on 64-bit targets.
const CbbStorage = extern struct { bytes: [128]u8 align(16) };

pub const shared_secret_len = 32;
const seed_len = 64;
const Seed = [seed_len]u8;

const public_usages = [_][]const u8{ "encapsulateKey", "encapsulateBits" };
const private_usages = [_][]const u8{ "decapsulateKey", "decapsulateBits" };

pub fn typeFromName(name: []const u8) ?CryptoKey.Type {
    if (std.ascii.eqlIgnoreCase(name, "ML-KEM-768")) return .ml_kem_768;
    if (std.ascii.eqlIgnoreCase(name, "ML-KEM-1024")) return .ml_kem_1024;
    return null;
}

pub fn isKeyType(key_type: CryptoKey.Type) bool {
    return key_type == .ml_kem_768 or key_type == .ml_kem_1024;
}

pub fn isPrivate(key: *const CryptoKey) bool {
    return key._key.len == seed_len;
}

fn Suite(comptime key_type: CryptoKey.Type) type {
    const small = key_type == .ml_kem_768;
    return struct {
        const public_len = if (small) 1184 else 1568;
        const ciphertext_len = if (small) 1088 else 1568;
        const PublicKey = if (small) c.MLKEM768_public_key else c.MLKEM1024_public_key;
        const PrivateKey = if (small) c.MLKEM768_private_key else c.MLKEM1024_private_key;
        const generate = if (small) c.MLKEM768_generate_key else c.MLKEM1024_generate_key;
        const fromSeed = if (small) c.MLKEM768_private_key_from_seed else c.MLKEM1024_private_key_from_seed;
        const publicFromPrivate = if (small) c.MLKEM768_public_from_private else c.MLKEM1024_public_from_private;
        const parse = if (small) c.MLKEM768_parse_public_key else c.MLKEM1024_parse_public_key;
        const marshal = if (small) c.MLKEM768_marshal_public_key else c.MLKEM1024_marshal_public_key;
        const encap = if (small) c.MLKEM768_encap else c.MLKEM1024_encap;
        const decap = if (small) c.MLKEM768_decap else c.MLKEM1024_decap;

        fn parsePublic(bytes: []const u8, out: *PublicKey) !void {
            var cbs: c.CBS = undefined;
            c.CBS_init(&cbs, bytes.ptr, bytes.len);
            if (parse(out, &cbs) != 1 or c.CBS_len(&cbs) != 0) return error.DataError;
        }

        fn parsePrivate(seed: []const u8, out: *PrivateKey) !void {
            if (fromSeed(out, seed.ptr, seed.len) != 1) return error.DataError;
        }
    };
}

fn create(key_type: CryptoKey.Type, bytes: []const u8, extractable: bool, usages: u16, exec: *const Execution) !*CryptoKey {
    return exec._factory.create(CryptoKey{
        ._type = key_type,
        ._extractable = extractable,
        ._usages = usages,
        ._key = try exec.arena.dupe(u8, bytes),
        ._vary = .{ .kem = {} },
    });
}

pub fn generateKey(key_type: CryptoKey.Type, extractable: bool, key_usages: []const []const u8, exec: *const Execution) !CryptoKey.Pair {
    var public_mask: u16 = 0;
    var private_mask: u16 = 0;
    for (key_usages) |usage| {
        const bit = common.usageBit(usage) orelse return error.SyntaxError;
        if (bit & CryptoKey.Usages.encapsulation != 0) {
            public_mask |= bit;
        } else if (bit & CryptoKey.Usages.decapsulation != 0) {
            private_mask |= bit;
        } else return error.SyntaxError;
    }
    // A private key that can do nothing is an error.
    if (private_mask == 0) return error.SyntaxError;

    var seed: Seed = undefined;
    defer std.crypto.secureZero(u8, &seed);
    return switch (key_type) {
        inline .ml_kem_768, .ml_kem_1024 => |tag| blk: {
            var public: [Suite(tag).public_len]u8 = undefined;
            // The expanded key is required as an output but only the seed is kept.
            var expanded: Suite(tag).PrivateKey = undefined;
            defer std.crypto.secureZero(u8, std.mem.asBytes(&expanded));
            Suite(tag).generate(&public, &seed, &expanded);
            break :blk .{
                .privateKey = try create(tag, &seed, extractable, private_mask, exec),
                .publicKey = try create(tag, &public, true, public_mask, exec),
            };
        },
        else => unreachable,
    };
}

pub fn importKey(
    key_type: CryptoKey.Type,
    format: []const u8,
    bytes: []const u8,
    extractable: bool,
    key_usages: []const []const u8,
    exec: *const Execution,
) !*CryptoKey {
    const private = if (std.mem.eql(u8, format, "raw-seed"))
        true
    else if (std.mem.eql(u8, format, "raw-public"))
        false
    else
        return error.NotSupported;

    const mask = try common.usageMaskInner(if (private) &private_usages else &public_usages, key_usages, private);
    switch (key_type) {
        inline .ml_kem_768, .ml_kem_1024 => |tag| if (private) {
            var key: Suite(tag).PrivateKey = undefined;
            try Suite(tag).parsePrivate(bytes, &key);
        } else {
            var key: Suite(tag).PublicKey = undefined;
            try Suite(tag).parsePublic(bytes, &key);
        },
        else => unreachable,
    }
    return create(key_type, bytes, extractable, mask, exec);
}

/// The public key matching a private one.
pub fn publicKey(private: *const CryptoKey, key_usages: []const []const u8, exec: *const Execution) !*CryptoKey {
    const mask = try common.usageMaskInner(&public_usages, key_usages, false);
    switch (private._type) {
        inline .ml_kem_768, .ml_kem_1024 => |tag| {
            const S = Suite(tag);
            var expanded: S.PrivateKey = undefined;
            try S.parsePrivate(private._key, &expanded);
            var public: S.PublicKey = undefined;
            S.publicFromPrivate(&public, &expanded);

            var encoded: [S.public_len]u8 = undefined;
            var storage: CbbStorage = undefined;
            const cbb: *c.CBB = @ptrCast(&storage);
            if (c.CBB_init_fixed(cbb, &encoded, encoded.len) != 1) return error.OperationError;
            if (S.marshal(cbb, &public) != 1 or c.CBB_len(cbb) != encoded.len) return error.OperationError;
            return create(tag, &encoded, true, mask, exec);
        },
        else => unreachable,
    }
}

pub const Encapsulated = struct {
    secret: [shared_secret_len]u8,
    ciphertext: []const u8,
};

pub fn encapsulate(key: *const CryptoKey, exec: *const Execution) !Encapsulated {
    if (!isKeyType(key._type) or isPrivate(key)) return error.InvalidAccessError;
    var result: Encapsulated = undefined;
    switch (key._type) {
        inline .ml_kem_768, .ml_kem_1024 => |tag| {
            var public: Suite(tag).PublicKey = undefined;
            try Suite(tag).parsePublic(key._key, &public);
            const ciphertext = try exec.call_arena.alloc(u8, Suite(tag).ciphertext_len);
            Suite(tag).encap(ciphertext.ptr, &result.secret, &public);
            result.ciphertext = ciphertext;
        },
        else => unreachable,
    }
    return result;
}

pub fn decapsulate(key: *const CryptoKey, ciphertext: []const u8) ![shared_secret_len]u8 {
    if (!isKeyType(key._type) or !isPrivate(key)) return error.InvalidAccessError;
    var secret: [shared_secret_len]u8 = undefined;
    switch (key._type) {
        inline .ml_kem_768, .ml_kem_1024 => |tag| {
            var private: Suite(tag).PrivateKey = undefined;
            try Suite(tag).parsePrivate(key._key, &private);
            // Fails only on a ciphertext of the wrong length; a forged one
            // yields an unrelated secret, as FIPS 203 requires.
            if (Suite(tag).decap(&secret, ciphertext.ptr, ciphertext.len, &private) != 1) return error.OperationError;
        },
        else => unreachable,
    }
    return secret;
}
