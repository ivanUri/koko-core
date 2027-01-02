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

//! AES importKey / encrypt for Web Crypto (AES-GCM).

const std = @import("std");
const crypto = @import("../../../../support/sys/libcrypto.zig");

const js = @import("../../../js/js.zig");
const Execution = js.Execution;
const algorithm = @import("algorithm.zig");

const CryptoKey = @import("../webcrypto/CryptoKey.zig");

/// Per WebCrypto: "Generate Key" operation for AES-CBC/CTR/GCM/KW.
/// Validation order matches the spec: usages → length → empty usages.
pub fn validate(params: algorithm.Init.AesKeyGen, key_usages: []const []const u8) !void {
    const allowed: []const []const u8 = blk: {
        if (eql(params.name, "AES-CBC") or
            eql(params.name, "AES-CTR") or
            eql(params.name, "AES-GCM"))
        {
            break :blk &.{ "encrypt", "decrypt", "wrapKey", "unwrapKey" };
        }
        if (eql(params.name, "AES-KW")) {
            break :blk &.{ "wrapKey", "unwrapKey" };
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

    if (params.length != 128 and params.length != 192 and params.length != 256) {
        return error.OperationError;
    }

    if (key_usages.len == 0) {
        return error.SyntaxError;
    }
}

pub fn importKey(
    params: algorithm.Init.AesKeyGen,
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
    params: algorithm.Init.AesKeyGen,
    key_data: []const u8,
    extractable: bool,
    key_usages: []const []const u8,
    exec: *const Execution,
) !*CryptoKey {
    if (!eql(params.name, "AES-GCM")) return error.NotSupported;

    const import_params: algorithm.Init.AesKeyGen = .{
        .name = params.name,
        .length = params.length,
    };
    try validate(import_params, key_usages);

    const expected_len = params.length / 8;
    if (key_data.len != expected_len) return error.OperationError;

    var mask: u8 = 0;
    for (key_usages) |usage| {
        if (std.mem.eql(u8, usage, "encrypt")) {
            mask |= CryptoKey.Usages.encrypt;
        } else if (std.mem.eql(u8, usage, "decrypt")) {
            mask |= CryptoKey.Usages.decrypt;
        } else if (std.mem.eql(u8, usage, "wrapKey")) {
            mask |= CryptoKey.Usages.wrapKey;
        } else if (std.mem.eql(u8, usage, "unwrapKey")) {
            mask |= CryptoKey.Usages.unwrapKey;
        } else {
            return error.SyntaxError;
        }
    }

    const key = try exec.arena.dupe(u8, key_data);

    return exec._factory.create(CryptoKey{
        ._type = .aes,
        ._extractable = extractable,
        ._usages = mask,
        ._key = key,
        ._vary = .{ .aes = {} },
    });
}

const Operation = enum { encrypt, decrypt, wrap, unwrap };

fn checkOperation(algo: algorithm.Encrypt, key: *const CryptoKey, operation: Operation) !algorithm.Encrypt.AesGcm {
    if (!algo.isAesGcm()) return error.NotSupported;
    if (key._type != .aes) return error.InvalidAccessError;
    const usage: u8 = switch (operation) {
        .encrypt => CryptoKey.Usages.encrypt,
        .decrypt => CryptoKey.Usages.decrypt,
        .wrap => CryptoKey.Usages.wrapKey,
        .unwrap => CryptoKey.Usages.unwrapKey,
    };
    if (key._usages & usage == 0) return error.InvalidAccessError;
    return switch (algo) {
        .aes_gcm => |params| params,
        else => error.NotSupported,
    };
}

fn validateGcm(params: algorithm.Encrypt.AesGcm, data_len: usize) !usize {
    const iv_len = params.iv.values.len;
    if (iv_len == 0 or iv_len > std.math.maxInt(c_int) or data_len > std.math.maxInt(c_int) - 16) return error.OperationError;
    if (params.additionalData) |aad| {
        if (aad.values.len > std.math.maxInt(c_int)) return error.OperationError;
    }
    // WebCrypto permits exactly these AES-GCM authentication tag sizes.
    const bits = params.tagLength orelse 128;
    return switch (bits) {
        32, 64, 96, 104, 112, 120, 128 => bits / 8,
        else => error.OperationError,
    };
}

pub fn encrypt(algo: algorithm.Encrypt, key: *const CryptoKey, data: []const u8, exec: *const Execution) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    const out = encryptBytes(algo, key, data, .encrypt, exec) catch |err|
        return local.rejectPromise(.{ .dom_exception = .{ .err = err } });
    return local.resolvePromise(js.ArrayBuffer{ .values = out });
}

pub fn decrypt(algo: algorithm.Encrypt, key: *const CryptoKey, data: []const u8, exec: *const Execution) !js.Promise {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    const out = decryptBytes(algo, key, data, .decrypt, exec) catch |err|
        return local.rejectPromise(.{ .dom_exception = .{ .err = err } });
    return local.resolvePromise(js.ArrayBuffer{ .values = out });
}

pub fn wrapBytes(algo: algorithm.Encrypt, key: *const CryptoKey, data: []const u8, exec: *const Execution) ![]const u8 {
    return encryptBytes(algo, key, data, .wrap, exec);
}

pub fn unwrapBytes(algo: algorithm.Encrypt, key: *const CryptoKey, data: []const u8, exec: *const Execution) ![]const u8 {
    return decryptBytes(algo, key, data, .unwrap, exec);
}

// The raw operations share the authenticated encryption implementation, but
// each public caller enforces its own usage. A wrap-only key is never treated
// as a general encryption key and vice versa.
fn encryptBytes(algo: algorithm.Encrypt, key: *const CryptoKey, data: []const u8, operation: Operation, exec: *const Execution) ![]const u8 {
    const params = try checkOperation(algo, key, operation);
    const tag_len = try validateGcm(params, data.len);
    const cipher = cipherForKey(key._key.len) orelse return error.OperationError;
    const ctx = crypto.EVP_CIPHER_CTX_new() orelse return error.OperationError;
    defer crypto.EVP_CIPHER_CTX_free(ctx);

    const iv = params.iv.values;
    if (crypto.EVP_EncryptInit_ex(ctx, cipher, null, key._key.ptr, null) != 1 or
        crypto.EVP_CIPHER_CTX_ctrl(ctx, crypto.EVP_CTRL_AEAD_SET_IVLEN, @intCast(iv.len), null) != 1 or
        crypto.EVP_EncryptInit_ex(ctx, null, null, null, iv.ptr) != 1)
    {
        return error.OperationError;
    }
    if (params.additionalData) |aad| {
        var ignored: c_int = 0;
        if (aad.values.len > 0 and crypto.EVP_EncryptUpdate(ctx, null, &ignored, aad.values.ptr, @intCast(aad.values.len)) != 1) return error.OperationError;
    }
    const out = try exec.call_arena.alloc(u8, data.len + tag_len);
    errdefer exec.call_arena.free(out);
    var out_len: c_int = 0;
    if (data.len > 0 and crypto.EVP_EncryptUpdate(ctx, out.ptr, &out_len, data.ptr, @intCast(data.len)) != 1) return error.OperationError;
    var final_len: c_int = 0;
    if (crypto.EVP_EncryptFinal_ex(ctx, out.ptr + @as(usize, @intCast(out_len)), &final_len) != 1) return error.OperationError;
    out_len += final_len;
    if (@as(usize, @intCast(out_len)) != data.len) return error.OperationError;
    if (crypto.EVP_CIPHER_CTX_ctrl(ctx, crypto.EVP_CTRL_AEAD_GET_TAG, @intCast(tag_len), out.ptr + data.len) != 1) return error.OperationError;
    return out;
}

fn decryptBytes(algo: algorithm.Encrypt, key: *const CryptoKey, data: []const u8, operation: Operation, exec: *const Execution) ![]const u8 {
    const params = try checkOperation(algo, key, operation);
    const tag_len = try validateGcm(params, data.len);
    if (data.len < tag_len) return error.OperationError;
    const cipher = cipherForKey(key._key.len) orelse return error.OperationError;
    const ctx = crypto.EVP_CIPHER_CTX_new() orelse return error.OperationError;
    defer crypto.EVP_CIPHER_CTX_free(ctx);

    const iv = params.iv.values;
    if (crypto.EVP_DecryptInit_ex(ctx, cipher, null, key._key.ptr, null) != 1 or
        crypto.EVP_CIPHER_CTX_ctrl(ctx, crypto.EVP_CTRL_AEAD_SET_IVLEN, @intCast(iv.len), null) != 1 or
        crypto.EVP_DecryptInit_ex(ctx, null, null, null, iv.ptr) != 1)
    {
        return error.OperationError;
    }
    if (params.additionalData) |aad| {
        var ignored: c_int = 0;
        if (aad.values.len > 0 and crypto.EVP_DecryptUpdate(ctx, null, &ignored, aad.values.ptr, @intCast(aad.values.len)) != 1) return error.OperationError;
    }
    const ciphertext = data[0 .. data.len - tag_len];
    const tag = data[ciphertext.len..];
    // Keep an addressable buffer for EVP_DecryptFinal_ex even on empty input.
    const out = try exec.call_arena.alloc(u8, ciphertext.len + 16);
    errdefer {
        @memset(out, 0);
        exec.call_arena.free(out);
    }
    var out_len: c_int = 0;
    if (ciphertext.len > 0 and crypto.EVP_DecryptUpdate(ctx, out.ptr, &out_len, ciphertext.ptr, @intCast(ciphertext.len)) != 1) return error.OperationError;
    if (crypto.EVP_CIPHER_CTX_ctrl(ctx, crypto.EVP_CTRL_AEAD_SET_TAG, @intCast(tag_len), @constCast(tag.ptr)) != 1) return error.OperationError;
    var final_len: c_int = 0;
    // No plaintext is returned unless authentication succeeds.
    if (crypto.EVP_DecryptFinal_ex(ctx, out.ptr + @as(usize, @intCast(out_len)), &final_len) != 1) return error.OperationError;
    const total: usize = @intCast(out_len + final_len);
    if (total != ciphertext.len) return error.OperationError;
    return out[0..total];
}

fn cipherForKey(key_len: usize) ?*const crypto.EVP_CIPHER {
    return switch (key_len) {
        16 => crypto.EVP_aes_128_gcm(),
        24 => crypto.EVP_aes_192_gcm(),
        32 => crypto.EVP_aes_256_gcm(),
        else => null,
    };
}

fn eql(a: []const u8, b: []const u8) bool {
    return std.ascii.eqlIgnoreCase(a, b);
}
