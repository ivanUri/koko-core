//! Explicit WebIDL string conversions. Reuse V8's ECMAScript ToString and
//! existing UTF-16/UTF-8 conversion primitives; no JavaScript polyfill at runtime.
//! https://webidl.spec.whatwg.org/#es-string-types
const js = @import("js.zig");

pub fn strictString(value: js.Value) !js.String {
    if (value.isString()) |str| return str;
    // Value.toString() is a legacy convenience helper that treats Symbol
    // specially. WebIDL instead requires ECMAScript ToString, which throws.
    if (value.isSymbol()) return error.TypeError;
    const handle = js.v8.v8__Value__ToString(value.handle, value.local.handle) orelse return error.JsException;
    return .{ .local = value.local, .handle = handle };
}

/// DOMString preserves the full sequence of UTF-16 code units (WTF-8).
pub fn domString(value: js.Value) ![]const u8 {
    const str = try strictString(value);
    return str.toWtf8Slice(value.local.call_arena);
}

/// USVString replaces unpaired surrogates with U+FFFD.
pub fn usvString(value: js.Value) ![]const u8 {
    return (try strictString(value)).toSlice();
}

/// ByteString uses one byte per code unit, not UTF-8. Consumers must opt in
/// only when their native storage and output path understand Latin-1 bytes.
pub fn byteString(value: js.Value) ![]const u8 {
    const str = try strictString(value);
    if (!str.containsOnlyOneByte()) return error.TypeError;
    return str.toOneByteSlice(value.local.call_arena);
}

/// Only for IDL explicitly annotated [LegacyNullToEmptyString].
pub fn legacyNullToEmptyString(value: js.Value) ![]const u8 {
    if (value.isNull()) return "";
    return domString(value);
}
