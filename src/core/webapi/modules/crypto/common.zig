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

//! Shared helpers for the symmetric SubtleCrypto algorithms (AES, HMAC):
//! usage-mask validation and the base64url codec used by the JWK format.

const std = @import("std");
const Allocator = std.mem.Allocator;

const CryptoKey = @import("../webcrypto/CryptoKey.zig");

/// Maps a usage string to its `CryptoKey.Usages` bit, or null if unknown.
pub fn usageBit(name: []const u8) ?u16 {
    const U = CryptoKey.Usages;
    const map = std.StaticStringMap(u16).initComptime(.{
        .{ "encrypt", U.encrypt },
        .{ "decrypt", U.decrypt },
        .{ "sign", U.sign },
        .{ "verify", U.verify },
        .{ "deriveKey", U.deriveKey },
        .{ "deriveBits", U.deriveBits },
        .{ "wrapKey", U.wrapKey },
        .{ "unwrapKey", U.unwrapKey },
        .{ "encapsulateKey", U.encapsulateKey },
        .{ "encapsulateBits", U.encapsulateBits },
        .{ "decapsulateKey", U.decapsulateKey },
        .{ "decapsulateBits", U.decapsulateBits },
    });
    return map.get(name);
}

/// Builds the usage bitmask, rejecting any usage not in `allowed` with
/// SyntaxError — matching the WebCrypto "Bad usages" failure path. An empty
/// list is also a SyntaxError (the "Empty usages" path), which is correct for
/// secret and private keys; public keys permit empty usages.
pub fn usageMask(allowed: []const []const u8, usages: []const []const u8) error{SyntaxError}!u16 {
    return usageMaskInner(allowed, usages, true);
}

/// As `usageMask`, but `reject_empty` controls whether an empty usage list is a
/// SyntaxError. Pass false for public keys.
pub fn usageMaskInner(allowed: []const []const u8, usages: []const []const u8, reject_empty: bool) error{SyntaxError}!u16 {
    var mask: u16 = 0;
    outer: for (usages) |usage| {
        for (allowed) |a| {
            if (std.mem.eql(u8, a, usage)) {
                mask |= usageBit(a).?;
                continue :outer;
            }
        }
        return error.SyntaxError;
    }
    if (reject_empty and usages.len == 0) {
        return error.SyntaxError;
    }
    return mask;
}

/// A JWK's "key_ops", when present, must permit every requested usage.
pub fn checkKeyOps(key_ops: ?[]const []const u8, usages: []const []const u8) error{DataError}!void {
    const permitted = key_ops orelse return;
    outer: for (usages) |usage| {
        for (permitted) |op| {
            if (std.mem.eql(u8, op, usage)) continue :outer;
        }
        return error.DataError;
    }
}

/// Decodes a base64url (or base64) string, tolerating either alphabet and
/// optional padding. Returns DataError on malformed input, per the JWK import
/// rules.
pub fn base64Decode(allocator: Allocator, input: []const u8) error{ OutOfMemory, DataError }![]u8 {
    // Normalize to base64url-no-pad: map the standard alphabet's +/ to -_ and
    // drop any '=' padding so a single decoder handles both forms.
    const normalized = try allocator.alloc(u8, input.len);
    var n: usize = 0;
    for (input) |c| {
        normalized[n] = switch (c) {
            '+' => '-',
            '/' => '_',
            '=' => continue,
            else => c,
        };
        n += 1;
    }

    const decoder = std.base64.url_safe_no_pad.Decoder;
    const size = decoder.calcSizeForSlice(normalized[0..n]) catch return error.DataError;
    const out = try allocator.alloc(u8, size);
    decoder.decode(out, normalized[0..n]) catch return error.DataError;
    return out;
}

/// Encodes bytes as base64url without padding (the JWK `k` representation).
pub fn base64Encode(allocator: Allocator, bytes: []const u8) error{OutOfMemory}![]const u8 {
    const encoder = std.base64.url_safe_no_pad.Encoder;
    const out = try allocator.alloc(u8, encoder.calcSize(bytes.len));
    return encoder.encode(out, bytes);
}
