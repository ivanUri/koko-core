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

const crypto = @import("../../../../support/sys/libcrypto.zig");

const js = @import("../../../js/js.zig");
const EC = @import("../crypto/EC.zig");
const MLKEM = @import("../crypto/MLKEM.zig");

/// Represents a cryptographic key obtained from one of the SubtleCrypto methods
/// generateKey(), deriveKey(), importKey(), or unwrapKey().
const CryptoKey = @This();

/// Algorithm being used.
_type: Type,
/// Whether the key is extractable.
_extractable: bool,
/// Bit flags of `usages`; see `Usages` type.
_usages: u16,
/// Raw bytes of key.
_key: []const u8,
/// Different algorithms may use different data structures;
/// this union can be used for such situations. Active field is understood
/// from `_type`.
_vary: union {
    /// Used by HMAC.
    digest: *const crypto.EVP_MD,
    /// Used by asymmetric algorithms (X25519, Ed25519).
    pkey: *crypto.EVP_PKEY,
    /// AES symmetric keys carry no extra state.
    aes: void,
    kdf: void,
    kem: void,
    /// ECDSA / ECDH; `_key` holds the raw material.
    ec: EC.Info,
},

/// https://developer.mozilla.org/en-US/docs/Web/API/CryptoKeyPair
pub const Pair = struct {
    privateKey: *CryptoKey,
    publicKey: *CryptoKey,
};

/// Key-creating functions expect this format.
pub const KeyOrPair = union(enum) { key: *CryptoKey, pair: Pair };

pub const Type = enum(u8) { hmac, rsa, x25519, aes, pbkdf2, hkdf, ml_kem_768, ml_kem_1024, ec };

/// Changing the names of fields would affect bitmask creation.
pub const Usages = struct {
    // zig fmt: off
    pub const encrypt    = 0x001;
    pub const decrypt    = 0x002;
    pub const sign       = 0x004;
    pub const verify     = 0x008;
    pub const deriveKey  = 0x010;
    pub const deriveBits = 0x020;
    pub const wrapKey    = 0x040;
    pub const unwrapKey  = 0x080;
    pub const encapsulateKey  = 0x100;
    pub const encapsulateBits = 0x200;
    pub const decapsulateKey  = 0x400;
    pub const decapsulateBits = 0x800;
    pub const encapsulation = encapsulateKey | encapsulateBits;
    pub const decapsulation = decapsulateKey | decapsulateBits;
    // zig fmt: on
};

pub inline fn canSign(self: *const CryptoKey) bool {
    return self._usages & Usages.sign != 0;
}

pub inline fn canVerify(self: *const CryptoKey) bool {
    return self._usages & Usages.verify != 0;
}

pub inline fn canEncrypt(self: *const CryptoKey) bool {
    return self._usages & Usages.encrypt != 0;
}

pub inline fn canDecrypt(self: *const CryptoKey) bool {
    return self._usages & Usages.decrypt != 0;
}

pub inline fn canDeriveBits(self: *const CryptoKey) bool {
    return self._usages & Usages.deriveBits != 0;
}

pub inline fn canDeriveKey(self: *const CryptoKey) bool {
    return self._usages & Usages.deriveKey != 0;
}

pub inline fn canExportKey(self: *const CryptoKey) bool {
    return self._extractable;
}

/// Only valid for HMAC.
pub inline fn getDigest(self: *const CryptoKey) *const crypto.EVP_MD {
    return self._vary.digest;
}

/// Only valid for asymmetric algorithms (X25519, Ed25519).
pub inline fn getKeyObject(self: *const CryptoKey) *crypto.EVP_PKEY {
    return self._vary.pkey;
}

const usage_names = [_]struct { []const u8, u16 }{
    .{ "encrypt", Usages.encrypt },               .{ "decrypt", Usages.decrypt },
    .{ "sign", Usages.sign },                     .{ "verify", Usages.verify },
    .{ "deriveKey", Usages.deriveKey },           .{ "deriveBits", Usages.deriveBits },
    .{ "wrapKey", Usages.wrapKey },               .{ "unwrapKey", Usages.unwrapKey },
    .{ "encapsulateKey", Usages.encapsulateKey }, .{ "encapsulateBits", Usages.encapsulateBits },
    .{ "decapsulateKey", Usages.decapsulateKey }, .{ "decapsulateBits", Usages.decapsulateBits },
};

pub fn getType(self: *const CryptoKey) []const u8 {
    return switch (self._type) {
        .hmac, .aes, .pbkdf2, .hkdf => "secret",
        .ec => if (self._vary.ec.private) "private" else "public",
        .ml_kem_768, .ml_kem_1024 => if (MLKEM.isPrivate(self)) "private" else "public",
        // Only the private half of a pair carries usages.
        .x25519, .rsa => if (self._usages != 0) "private" else "public",
    };
}

pub fn getExtractable(self: *const CryptoKey) bool {
    return self._extractable;
}

pub fn getUsages(self: *const CryptoKey, exec: *const js.Execution) ![]const []const u8 {
    var list: std.ArrayList([]const u8) = .empty;
    for (usage_names) |entry| {
        if (self._usages & entry[1] != 0) try list.append(exec.call_arena, entry[0]);
    }
    return list.items;
}

fn hashName(digest: *const crypto.EVP_MD) []const u8 {
    if (digest == crypto.EVP_sha1()) return "SHA-1";
    if (digest == crypto.EVP_sha384()) return "SHA-384";
    if (digest == crypto.EVP_sha512()) return "SHA-512";
    return "SHA-256";
}

pub fn getAlgorithm(self: *const CryptoKey, exec: *const js.Execution) !js.Object {
    const local = exec.context.local.?;
    const result = local.newObject();
    const name: []const u8 = switch (self._type) {
        .hmac => "HMAC",
        .aes => "AES-GCM",
        .pbkdf2 => "PBKDF2",
        .hkdf => "HKDF",
        .x25519 => "X25519",
        .ml_kem_768 => "ML-KEM-768",
        .ml_kem_1024 => "ML-KEM-1024",
        .ec => self._vary.ec.name(),
        .rsa => "RSASSA-PKCS1-v1_5",
    };
    _ = try result.set("name", name, .{});
    switch (self._type) {
        .hmac => {
            const hash = local.newObject();
            _ = try hash.set("name", hashName(self._vary.digest), .{});
            _ = try result.set("hash", hash, .{});
            _ = try result.set("length", self._key.len * 8, .{});
        },
        .aes => _ = try result.set("length", self._key.len * 8, .{}),
        .ec => _ = try result.set("namedCurve", self._vary.ec.curve.label(), .{}),
        else => {},
    }
    return result;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(CryptoKey);

    pub const Meta = struct {
        pub const name = "CryptoKey";

        pub var class_id: bridge.ClassId = undefined;
        pub const prototype_chain = bridge.prototypeChain();
    };

    pub const @"type" = bridge.accessor(CryptoKey.getType, null, .{});
    pub const extractable = bridge.accessor(CryptoKey.getExtractable, null, .{});
    pub const algorithm = bridge.accessor(CryptoKey.getAlgorithm, null, .{});
    pub const usages = bridge.accessor(CryptoKey.getUsages, null, .{});
};
