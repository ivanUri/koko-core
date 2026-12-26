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

//! Key derivation using pinned BoringSSL primitives.
const std = @import("std");
const js = @import("../../../js/js.zig");
const CryptoKey = @import("../webcrypto/CryptoKey.zig");
const crypto = @import("../../../../support/sys/libcrypto.zig");
const algorithm = @import("algorithm.zig");
const Execution = js.Execution;

pub const Error = error{ InvalidAccessError, NotSupported, OperationError, OutOfMemory };

fn outputLen(length: ?u32) Error!usize {
    const bits = length orelse return error.OperationError;
    // This runtime currently derives synchronously. Bound allocations.
    if (bits == 0 or bits % 8 != 0 or bits / 8 > 1024 * 1024) return error.OperationError;
    return bits / 8;
}

fn findDigest(name: []const u8) Error!*const crypto.EVP_MD {
    var buffer: [16]u8 = undefined;
    if (name.len > buffer.len) return error.NotSupported;
    return crypto.findDigest(std.ascii.upperString(&buffer, name)) catch error.NotSupported;
}

pub fn pbkdf2(base_key: *const CryptoKey, params: algorithm.Derive.Pbkdf2Params, length: ?u32, usage_ok: bool, exec: *const Execution) Error![]const u8 {
    if (!std.ascii.eqlIgnoreCase(params.name, "PBKDF2")) return error.NotSupported;
    if (!usage_ok or base_key._type != .pbkdf2) return error.InvalidAccessError;
    const digest = try findDigest(params.hash.name());
    const len = try outputLen(length);
    // Bound synchronous CPU work as well as the iteration count.
    const blocks = (len + crypto.EVP_MD_size(digest) - 1) / crypto.EVP_MD_size(digest);
    if (params.iterations == 0 or @as(u64, params.iterations) * blocks > 1_000_000) return error.OperationError;
    const out = try exec.call_arena.alloc(u8, len);
    if (crypto.PKCS5_PBKDF2_HMAC(base_key._key.ptr, base_key._key.len, params.salt.ptr, params.salt.len, params.iterations, digest, out.len, out.ptr) != 1) return error.OperationError;
    return out;
}

pub fn hkdf(base_key: *const CryptoKey, params: algorithm.Derive.HkdfParams, length: ?u32, usage_ok: bool, exec: *const Execution) Error![]const u8 {
    if (!std.ascii.eqlIgnoreCase(params.name, "HKDF")) return error.NotSupported;
    if (!usage_ok or base_key._type != .hkdf) return error.InvalidAccessError;
    const digest = try findDigest(params.hash.name());
    const len = try outputLen(length);
    if (len > 255 * crypto.EVP_MD_size(digest)) return error.OperationError;
    const out = try exec.call_arena.alloc(u8, len);
    if (crypto.HKDF(out.ptr, out.len, digest, base_key._key.ptr, base_key._key.len, params.salt.ptr, params.salt.len, params.info.ptr, params.info.len) != 1) return error.OperationError;
    return out;
}
