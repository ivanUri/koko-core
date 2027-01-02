// Structured serialization of stored values. A record is kept as bytes, so it
// can be read back into any realm of the origin.
//
// Blob, File and symmetric CryptoKey objects are supported as host objects,
// wherever they appear in the value. Other platform objects, including
// asymmetric CryptoKeys, throw DataCloneError.

const std = @import("std");
const js = @import("../../../js/js.zig");
const TaggedOpaque = @import("../../../js/TaggedOpaque.zig");
const crypto = @import("../../../../support/sys/libcrypto.zig");

const Blob = @import("../fileapi/Blob.zig");
const File = @import("../fileapi/File.zig");
const CryptoKey = @import("../webcrypto/CryptoKey.zig");
const EC = @import("../crypto/EC.zig");

const v8 = js.v8;
const Allocator = std.mem.Allocator;

const Tag = enum(u32) { blob = 1, file = 2, crypto_key = 3 };

const Writer = struct {
    local: *const js.Local,
    serializer: *v8.ValueSerializer = undefined,

    fn uint(self: *Writer, value: u64) void {
        v8.v8__ValueSerializer__WriteUint64(self.serializer, value);
    }

    fn slice(self: *Writer, bytes: []const u8) void {
        self.uint(bytes.len);
        v8.v8__ValueSerializer__WriteRawBytes(self.serializer, bytes.ptr, bytes.len);
    }

    fn hostObject(self: *Writer, value: js.Value) bool {
        const handle: *const v8.Object = @ptrCast(value.handle);
        if (value.isBranded(File)) {
            const file = TaggedOpaque.fromJS(*File, handle) catch return false;
            v8.v8__ValueSerializer__WriteUint32(self.serializer, @backingInt(Tag.file));
            self.slice(file.getDataType());
            self.slice(file.getDataSlice());
            self.slice(file.getName());
            self.uint(@bitCast(@as(i64, @intFromFloat(file.getLastModified()))));
            return true;
        }
        if (value.isBranded(Blob)) {
            const blob = TaggedOpaque.fromJS(*Blob, handle) catch return false;
            v8.v8__ValueSerializer__WriteUint32(self.serializer, @backingInt(Tag.blob));
            self.slice(blob.getType());
            self.slice(blob.getSlice());
            return true;
        }
        if (value.isBranded(CryptoKey)) {
            const key = TaggedOpaque.fromJS(*CryptoKey, handle) catch return false;
            const digest: u32 = switch (key._type) {
                .aes, .pbkdf2, .hkdf => 0,
                .hmac => digestCode(key._vary.digest) orelse return false,
                // For EC keys this field carries the curve and the key's role.
                .ec => @as(u32, @backingInt(key._vary.ec.curve)) |
                    @as(u32, @intFromBool(key._vary.ec.ecdh)) << 8 |
                    @as(u32, @intFromBool(key._vary.ec.private)) << 9,
                .rsa, .x25519, .ml_kem_768, .ml_kem_1024 => return false,
            };
            v8.v8__ValueSerializer__WriteUint32(self.serializer, @backingInt(Tag.crypto_key));
            v8.v8__ValueSerializer__WriteUint32(self.serializer, @backingInt(key._type));
            v8.v8__ValueSerializer__WriteUint32(self.serializer, @intFromBool(key._extractable));
            v8.v8__ValueSerializer__WriteUint32(self.serializer, key._usages);
            v8.v8__ValueSerializer__WriteUint32(self.serializer, digest);
            self.slice(key._key);
            return true;
        }
        return false;
    }
};

fn digestCode(digest: *const crypto.EVP_MD) ?u32 {
    if (digest == crypto.EVP_sha1()) return 1;
    if (digest == crypto.EVP_sha256()) return 256;
    if (digest == crypto.EVP_sha384()) return 384;
    if (digest == crypto.EVP_sha512()) return 512;
    return null;
}

fn digestFromCode(code: u32) ?*const crypto.EVP_MD {
    return switch (code) {
        1 => crypto.EVP_sha1(),
        256 => crypto.EVP_sha256(),
        384 => crypto.EVP_sha384(),
        512 => crypto.EVP_sha512(),
        else => null,
    };
}

fn throwError(isolate: ?*v8.Isolate) void {
    const iso = isolate orelse return;
    const message = v8.v8__String__NewFromUtf8(iso, "The object cannot be cloned.", v8.kNormal, -1);
    const value = v8.v8__Exception__Error(message) orelse return;
    _ = v8.v8__Isolate__ThrowException(iso, value);
}

fn writeHostObject(data: ?*anyopaque, isolate: ?*v8.Isolate, object: ?*const v8.Object) callconv(.c) v8.MaybeBool {
    const writer: *Writer = @ptrCast(@alignCast(data.?));
    if (object) |handle| {
        const value: js.Value = .{ .local = writer.local, .handle = @ptrCast(handle) };
        if (writer.hostObject(value)) return .{ .has_value = true, .value = true };
    }
    throwError(isolate);
    return .{ .has_value = true, .value = false };
}

fn throwDataCloneError(_: ?*anyopaque, _: ?*const v8.String) callconv(.c) void {}

fn sharedArrayBufferId(_: ?*anyopaque, isolate: ?*v8.Isolate, _: ?*const v8.SharedArrayBuffer, _: ?*u32) callconv(.c) bool {
    throwError(isolate);
    return false;
}

/// Serialize `value` into bytes owned by `allocator`.
pub fn serialize(value: js.Value, allocator: Allocator) ![]u8 {
    const local = value.local;
    var try_catch: js.TryCatch = undefined;
    try_catch.init(local);
    defer try_catch.deinit();

    var writer: Writer = .{ .local = local };
    const serializer = v8.v8__ValueSerializer__New(local.isolate.handle, &.{
        .data = &writer,
        .get_shared_array_buffer_id = sharedArrayBufferId,
        .write_host_object = writeHostObject,
        .throw_data_clone_error = throwDataCloneError,
    }) orelse return error.DataClone;
    defer v8.v8__ValueSerializer__DELETE(serializer);
    writer.serializer = serializer;

    v8.v8__ValueSerializer__WriteHeader(serializer);
    var written: v8.MaybeBool = undefined;
    v8.v8__ValueSerializer__WriteValue(serializer, local.handle, value.handle, &written);
    if (!written.has_value or !written.value) return error.DataClone;

    var size: usize = undefined;
    const data = v8.v8__ValueSerializer__Release(serializer, &size) orelse return error.DataClone;
    defer v8.v8__ValueSerializer__FreeBuffer(data);
    return allocator.dupe(u8, data[0..size]);
}

const Reader = struct {
    local: *const js.Local,
    deserializer: *v8.ValueDeserializer = undefined,

    fn uint32(self: *Reader) !u32 {
        var out: u32 = 0;
        if (!v8.v8__ValueDeserializer__ReadUint32(self.deserializer, &out)) return error.DataClone;
        return out;
    }

    fn uint(self: *Reader) !u64 {
        var out: u64 = 0;
        if (!v8.v8__ValueDeserializer__ReadUint64(self.deserializer, &out)) return error.DataClone;
        return out;
    }

    /// Borrows from the serialized buffer.
    fn slice(self: *Reader) ![]const u8 {
        const length: usize = @intCast(try self.uint());
        if (length == 0) return "";
        var out: ?*const anyopaque = null;
        if (!v8.v8__ValueDeserializer__ReadRawBytes(self.deserializer, length, &out)) return error.DataClone;
        const bytes: [*]const u8 = @ptrCast(out orelse return error.DataClone);
        return bytes[0..length];
    }

    fn hostObject(self: *Reader) !*const v8.Object {
        const exec = &self.local.ctx.execution;
        const page = exec.context.page;
        const tag: Tag = switch (try self.uint32()) {
            @backingInt(Tag.blob) => .blob,
            @backingInt(Tag.file) => .file,
            @backingInt(Tag.crypto_key) => .crypto_key,
            else => return error.DataClone,
        };
        switch (tag) {
            .blob => {
                const mime = try self.slice();
                const data = try self.slice();
                const blob = try Blob.initFromBytes(data, mime, false, page);
                return (try self.local.mapZigInstanceToJs(null, blob)).handle;
            },
            .file => {
                const mime = try self.slice();
                const data = try self.slice();
                const name = try self.slice();
                const last_modified: i64 = @bitCast(try self.uint());

                const arena = try page.session.getArena(.large, "File.idb");
                errdefer page.session.releaseArena(arena);
                const file = try page.factory.blob(arena, File{
                    ._proto = undefined,
                    ._name = try arena.dupe(u8, name),
                    ._last_modified = last_modified,
                });
                file.adoptBlobBytes(try arena.dupe(u8, data), try arena.dupe(u8, mime));
                return (try self.local.mapZigInstanceToJs(null, file)).handle;
            },
            .crypto_key => {
                const key_type = try self.uint32();
                const extractable = try self.uint32() != 0;
                const usages: u8 = @intCast(try self.uint32());
                const digest = try self.uint32();
                const bytes = try exec.arena.dupe(u8, try self.slice());
                const typ: CryptoKey.Type = switch (key_type) {
                    @backingInt(CryptoKey.Type.hmac) => .hmac,
                    @backingInt(CryptoKey.Type.aes) => .aes,
                    @backingInt(CryptoKey.Type.pbkdf2) => .pbkdf2,
                    @backingInt(CryptoKey.Type.hkdf) => .hkdf,
                    @backingInt(CryptoKey.Type.ec) => .ec,
                    else => return error.DataClone,
                };
                const key = try exec._factory.create(CryptoKey{
                    ._type = typ,
                    ._extractable = extractable,
                    ._usages = usages,
                    ._key = bytes,
                    ._vary = switch (typ) {
                        .hmac => .{ .digest = digestFromCode(digest) orelse return error.DataClone },
                        .aes => .{ .aes = {} },
                        .ec => .{ .ec = .{
                            .curve = std.enums.fromInt(EC.Curve, digest & 0xff) orelse return error.DataClone,
                            .ecdh = digest & 0x100 != 0,
                            .private = digest & 0x200 != 0,
                        } },
                        else => .{ .kdf = {} },
                    },
                });
                return (try self.local.mapZigInstanceToJs(null, key)).handle;
            },
        }
    }
};

fn readHostObject(data: ?*anyopaque, isolate: ?*v8.Isolate) callconv(.c) ?*const v8.Object {
    const reader: *Reader = @ptrCast(@alignCast(data.?));
    return reader.hostObject() catch {
        throwError(isolate);
        return null;
    };
}

fn sharedArrayBufferFromId(_: ?*anyopaque, isolate: ?*v8.Isolate, _: u32) callconv(.c) ?*const v8.SharedArrayBuffer {
    throwError(isolate);
    return null;
}

/// Recreate a stored value in the realm of `local`.
pub fn deserialize(local: *const js.Local, bytes: []const u8) !js.Value {
    var reader: Reader = .{ .local = local };
    const deserializer = v8.v8__ValueDeserializer__New(local.isolate.handle, bytes.ptr, bytes.len, &.{
        .data = &reader,
        .read_host_object = readHostObject,
        .get_shared_array_buffer_from_id = sharedArrayBufferFromId,
    }) orelse return error.DataClone;
    defer v8.v8__ValueDeserializer__DELETE(deserializer);
    reader.deserializer = deserializer;

    var header: v8.MaybeBool = undefined;
    v8.v8__ValueDeserializer__ReadHeader(deserializer, local.handle, &header);
    if (!header.has_value or !header.value) return error.DataClone;
    const handle = v8.v8__ValueDeserializer__ReadValue(deserializer, local.handle) orelse return error.DataClone;
    return .{ .local = local, .handle = handle };
}
