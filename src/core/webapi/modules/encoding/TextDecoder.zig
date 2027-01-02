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
const idl = @import("koko_idl");
const RC = @import("../../../../support/rc.zig").RC;

const js = @import("../../../js/js.zig");
const WebIDLAdapter = @import("../../../js/WebIDLAdapter.zig");
const IdlHost = @import("../../../js/WebIDLHost.zig");
const generated = @import("../../../js/webidl_native.zig").generated.TextDecoder;
const Page = @import("../../../browser/Page.zig");

const html5ever = @import("../../../parser/html5ever.zig");

const Allocator = std.mem.Allocator;

const TextDecoder = @This();

_rc: RC(u8) = .{},
_fatal: bool,
_arena: Allocator,
_ignore_bom: bool,
_bom_seen: bool,
_decoder: ?*anyopaque, // Persistent streaming decoder
_encoding_handle: *anyopaque,
_encoding_name: []const u8,
_lowercase_name: []const u8, // Cached lowercase version of encoding name

const InitOpts = struct {
    fatal: bool = false,
    ignoreBOM: bool = false,
};

pub fn init(label_: ?[]const u8, opts_: ?InitOpts, page: *Page) !*TextDecoder {
    const label = label_ orelse "utf-8";

    const info = html5ever.encoding_for_label(label.ptr, label.len);
    if (!info.isValid()) {
        return error.RangeError;
    }

    // Check for "replacement" encoding - it's not usable for decoding per spec
    const enc_name = info.name();
    if (std.mem.eql(u8, enc_name, "replacement")) {
        return error.RangeError;
    }

    const arena = try page.getArena(.large, "TextDecoder");
    errdefer page.releaseArena(arena);

    const opts = opts_ orelse InitOpts{};
    const self = try arena.create(TextDecoder);
    self.* = .{
        ._arena = arena,
        ._fatal = opts.fatal,
        ._ignore_bom = opts.ignoreBOM,
        ._encoding_handle = info.handle.?,
        ._decoder = null,
        ._bom_seen = false,
        ._lowercase_name = "", // Will be lazily allocated
        ._encoding_name = enc_name, // Points to static Rust memory
    };
    return self;
}

pub fn deinit(self: *TextDecoder, page: *Page) void {
    if (self._decoder) |decoder| {
        html5ever.encoding_decoder_free(decoder);
    }
    page.releaseArena(self._arena);
}

pub fn releaseRef(self: *TextDecoder, page: *Page) void {
    self._rc.release(self, page);
}

pub fn acquireRef(self: *TextDecoder) void {
    self._rc.acquire();
}

pub fn getIgnoreBOM(self: *const TextDecoder) bool {
    return self._ignore_bom;
}

pub fn getFatal(self: *const TextDecoder) bool {
    return self._fatal;
}

pub fn getEncoding(self: *TextDecoder) ![]const u8 {
    // Spec requires lowercase encoding name
    // Allocate buffer for lowercase name on first access
    if (self._lowercase_name.len > 0) {
        return self._lowercase_name;
    }
    self._lowercase_name = try std.ascii.allocLowerString(self._arena, self._encoding_name);
    return self._lowercase_name;
}

const DecodeOpts = struct {
    stream: bool = false,
};

pub fn decode(self: *TextDecoder, input_: ?[]const u8, opts_: ?DecodeOpts) ![]const u8 {
    const opts: DecodeOpts = opts_ orelse .{};
    const input = input_ orelse "";

    if (opts.stream) {
        // Streaming mode: create decoder if needed, keep it alive
        if (self._decoder == null) {
            self._decoder = html5ever.encoding_decoder_new(self._encoding_handle);
            if (self._decoder == null) {
                return error.OutOfMemory;
            }
        }
        return self._decode(input, self._decoder, false);
    }

    if (self._decoder) |decoder| {
        // Non-streaming with existing decoder: flush with is_last=true, then free
        const result = try self._decode(input, decoder, true);

        // on error, _decode will free the decoder. So we only free it on non-error
        html5ever.encoding_decoder_free(decoder);
        self._decoder = null;
        return result;
    }

    // non-streaming, no existing decoder
    return self._decode(input, null, true);
}

/// Decode an in-memory byte sequence with the Encoding Standard's one-shot
/// decoder. This is shared by APIs such as FileReader that need the same
/// label resolution, UTF-8 output sizing, and BOM handling without owning a
/// persistent TextDecoder object or its streaming state.
/// "UTF-8 decode" drops a leading BOM. Consumers that hand body bytes on as
/// text or JSON need this; byte consumers keep the original bytes.
pub fn stripUtf8Bom(bytes: []const u8) []const u8 {
    return if (std.mem.startsWith(u8, bytes, "\xef\xbb\xbf")) bytes[3..] else bytes;
}

pub fn decodeBytes(arena: Allocator, label_: ?[]const u8, input: []const u8) ![]const u8 {
    const label = label_ orelse "utf-8";
    const info = html5ever.encoding_for_label(label.ptr, label.len);
    if (!info.isValid()) return error.RangeError;

    const encoding_name = info.name();
    if (std.mem.eql(u8, encoding_name, "replacement")) return error.RangeError;

    if (input.len == 0) return "";

    const max_out = html5ever.encoding_max_utf8_buffer_length(info.handle.?, input.len);
    if (max_out == 0) return "";

    const output = try arena.alloc(u8, max_out);
    const result = html5ever.encoding_decode(
        info.handle.?,
        input.ptr,
        input.len,
        output.ptr,
        output.len,
        1,
    );

    return stripBom(output[0..result.bytes_written]);
}

fn _decode(self: *TextDecoder, input: []const u8, streaming_decoder: ?*anyopaque, is_last: bool) ![]const u8 {
    if (input.len == 0 and !is_last) {
        return "";
    }

    // Calculate max output size (add extra for potential buffered bytes when finishing)
    const max_out = html5ever.encoding_max_utf8_buffer_length(
        self._encoding_handle,
        if (input.len == 0) 4 else input.len,
    );

    if (max_out == 0) {
        return "";
    }

    // Allocate output buffer
    const output = try self._arena.alloc(u8, max_out);

    // Decode using either streaming or one-shot decoder
    const result = if (streaming_decoder) |decoder|
        html5ever.encoding_decoder_decode(
            decoder,
            input.ptr,
            input.len,
            output.ptr,
            output.len,
            @intFromBool(is_last),
        )
    else
        html5ever.encoding_decode(
            self._encoding_handle,
            input.ptr,
            input.len,
            output.ptr,
            output.len,
            1, // is_last = true for one-shot
        );

    // Handle errors in fatal mode
    if (self._fatal and result.hadErrors()) {
        if (streaming_decoder != null) {
            // Reset decoder on error
            if (self._decoder) |decoder| {
                html5ever.encoding_decoder_free(decoder);
                self._decoder = null;
            }
        }
        self._bom_seen = false;
        return error.TypeError;
    }

    var decoded: []const u8 = output[0..result.bytes_written];

    // Handle BOM stripping
    if (!self._bom_seen and !self._ignore_bom) {
        decoded = stripBom(decoded);
        self._bom_seen = true;
    }

    return decoded;
}

fn stripBom(data: []const u8) []const u8 {
    // UTF-8 BOM in decoded output appears as U+FEFF (EF BB BF in UTF-8)
    const bom = "\u{FEFF}";
    if (std.mem.startsWith(u8, data, bom)) {
        return data[bom.len..];
    }
    return data;
}

fn labelBytes(local: *const js.Local, units: []const u16) ![]const u8 {
    const bytes = try local.call_arena.alloc(u8, units.len);
    for (units, 0..) |unit, index| {
        if (unit > 0x7f) return error.RangeError;
        bytes[index] = @intCast(unit);
    }
    return bytes;
}

fn dictionaryBoolean(dictionary: idl.binding.DictionaryValue, name: []const u8, default: bool) idl.binding.Error!bool {
    for (dictionary.fields) |field| {
        if (!field.present or !std.mem.eql(u8, field.name, name)) continue;
        return switch (field.value.value) {
            .boolean => |value| value,
            else => error.TypeError,
        };
    }
    return default;
}

fn nativeConstruct(userdata: *anyopaque, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Construct = @ptrCast(@alignCast(userdata));
    if (arguments.len != 2) return error.TypeError;
    const label_units = switch (arguments[0].value) {
        .dom_string => |units| units,
        else => return error.TypeError,
    };
    const label = labelBytes(state.adapter.local, label_units) catch |err| return WebIDLAdapter.conversionFailure(err);
    const options = switch (arguments[1].value) {
        .dictionary => |dictionary| InitOpts{
            .fatal = dictionaryBoolean(dictionary, "fatal", false) catch |err| return err,
            .ignoreBOM = dictionaryBoolean(dictionary, "ignoreBOM", false) catch |err| return err,
        },
        else => return error.TypeError,
    };
    const instance = TextDecoder.init(label, options, state.adapter.local.ctx.page) catch |err| return WebIDLAdapter.conversionFailure(err);
    return IdlHost.constructed(state, instance);
}

fn nativeGetEncoding(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Instance(TextDecoder) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoder, receiver);
    const value = state.instance.getEncoding() catch |err| return WebIDLAdapter.conversionFailure(err);
    const units = IdlHost.utf8ToUtf16(state.adapter.local, value) catch |err| return WebIDLAdapter.conversionFailure(err);
    return .{ .kind = .dom_string, .value = .{ .dom_string = units } };
}

fn nativeGetFatal(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Instance(TextDecoder) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoder, receiver);
    return .{ .kind = .boolean, .value = .{ .boolean = state.instance.getFatal() } };
}

fn nativeGetIgnoreBOM(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Instance(TextDecoder) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoder, receiver);
    return .{ .kind = .boolean, .value = .{ .boolean = state.instance.getIgnoreBOM() } };
}

fn nativeDecode(userdata: *anyopaque, receiver: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Instance(TextDecoder) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoder, receiver);
    if (arguments.len != 2) return error.TypeError;
    var input: ?[]const u8 = null;
    switch (arguments[0].value) {
        .null => {},
        .buffer_source => |source| input = source.bytes,
        else => return error.TypeError,
    }
    const options = switch (arguments[1].value) {
        .dictionary => |dictionary| DecodeOpts{ .stream = dictionaryBoolean(dictionary, "stream", false) catch |err| return err },
        .null => DecodeOpts{},
        else => return error.TypeError,
    };
    const decoded = state.instance.decode(input, options) catch |err| return WebIDLAdapter.conversionFailure(err);
    const units = IdlHost.utf8ToUtf16(state.adapter.local, decoded) catch |err| return WebIDLAdapter.conversionFailure(err);
    return .{ .kind = .usv_string, .value = .{ .usv_string = units } };
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(TextDecoder);

    pub const Meta = struct {
        pub const name = "TextDecoder";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = js.bridge.Constructor{ .arity = 0, .func = IdlHost.constructor(generated.make_init, nativeConstruct) };
    pub const decode = js.bridge.Function{ .static = false, .arity = 0, .func = IdlHost.method(TextDecoder, generated.make_decode, nativeDecode) };
    pub const encoding = js.bridge.Accessor{ .getter = IdlHost.getter(TextDecoder, generated.make_encoding, nativeGetEncoding) };
    pub const fatal = js.bridge.Accessor{ .getter = IdlHost.getter(TextDecoder, generated.make_fatal, nativeGetFatal) };
    pub const ignoreBOM = js.bridge.Accessor{ .getter = IdlHost.getter(TextDecoder, generated.make_ignoreBOM, nativeGetIgnoreBOM) };
};

const testing = @import("../../../../testing/testing.zig");
test "Platform object shapes" {
    try testing.htmlRunner("regression/dom_platform_shapes.html", .{});
}

test "WebApi: TextDecoder" {
    try testing.htmlRunner("regression/text_decoder_generated_binding.html", .{});
}
