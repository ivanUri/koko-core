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
const RC = @import("../../../support/rc.zig").RC;

const js = @import("../../js/js.zig");
const Caller = js.Caller;
const TaggedOpaque = @import("../../js/TaggedOpaque.zig");
const WebIDLAdapter = @import("../../js/WebIDLAdapter.zig");
const generated = @import("../../js/webidl_native.zig").generated.TextDecoder;
const Page = @import("../../browser/Page.zig");

const html5ever = @import("../../parser/html5ever.zig");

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

const CallbackState = struct {
    adapter: *WebIDLAdapter,
    instance: *TextDecoder,
};

const ConstructorState = struct {
    adapter: *WebIDLAdapter,
    this_handle: *const js.v8.Object,
};

fn bindingArguments(local: *const js.Local, info: Caller.FunctionCallbackInfo) ![]idl.binding.Value {
    const arguments = try local.call_arena.alloc(idl.binding.Value, info.length());
    for (arguments, 0..) |*argument, index| {
        argument.* = WebIDLAdapter.toBindingValue(&.{ .local = local }, info.getArg(@intCast(index), local));
    }
    return arguments;
}

fn receiverValue(local: *const js.Local, info: Caller.FunctionCallbackInfo) idl.binding.Value {
    const receiver = js.Value{ .local = local, .handle = @ptrCast(info.getThis()) };
    return WebIDLAdapter.toBindingValue(&.{ .local = local }, receiver);
}

fn bindingFailure(local: *const js.Local, info: Caller.FunctionCallbackInfo, err: anyerror) void {
    Caller.handleWebIDLBindingError(local, err, info);
}

fn labelBytes(local: *const js.Local, units: []const u16) ![]const u8 {
    const bytes = try local.call_arena.alloc(u8, units.len);
    for (units, 0..) |unit, index| {
        if (unit > 0x7f) return error.RangeError;
        bytes[index] = @intCast(unit);
    }
    return bytes;
}

fn utf8ToUtf16(local: *const js.Local, bytes: []const u8) ![]u16 {
    var count: usize = 0;
    var index: usize = 0;
    while (index < bytes.len) {
        const length = std.unicode.utf8ByteSequenceLength(bytes[index]) catch return error.TypeError;
        if (index + length > bytes.len) return error.TypeError;
        const codepoint = std.unicode.utf8Decode(bytes[index .. index + length]) catch return error.TypeError;
        count += if (codepoint > 0xffff) 2 else 1;
        index += length;
    }
    const units = try local.call_arena.alloc(u16, count);
    var out: usize = 0;
    index = 0;
    while (index < bytes.len) {
        const length = std.unicode.utf8ByteSequenceLength(bytes[index]) catch return error.TypeError;
        const codepoint = std.unicode.utf8Decode(bytes[index .. index + length]) catch return error.TypeError;
        if (codepoint <= 0xffff) {
            units[out] = @intCast(codepoint);
            out += 1;
        } else {
            const scalar = codepoint - 0x10000;
            units[out] = @intCast(0xd800 + (scalar >> 10));
            units[out + 1] = @intCast(0xdc00 + (scalar & 0x3ff));
            out += 2;
        }
        index += length;
    }
    return units;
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
    const state: *ConstructorState = @ptrCast(@alignCast(userdata));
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
    const object = state.adapter.local.mapZigInstanceToJs(state.this_handle, instance) catch |err| return WebIDLAdapter.conversionFailure(err);
    return .{ .kind = .object, .value = .{ .object = state.adapter.toBindingValue(object.toValue()) } };
}

fn nativeGetEncoding(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *CallbackState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoder, receiver);
    const value = state.instance.getEncoding() catch |err| return WebIDLAdapter.conversionFailure(err);
    const units = utf8ToUtf16(state.adapter.local, value) catch |err| return WebIDLAdapter.conversionFailure(err);
    return .{ .kind = .dom_string, .value = .{ .dom_string = units } };
}

fn nativeGetFatal(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *CallbackState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoder, receiver);
    return .{ .kind = .boolean, .value = .{ .boolean = state.instance.getFatal() } };
}

fn nativeGetIgnoreBOM(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *CallbackState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoder, receiver);
    return .{ .kind = .boolean, .value = .{ .boolean = state.instance.getIgnoreBOM() } };
}

fn nativeDecode(userdata: *anyopaque, receiver: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *CallbackState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoder, receiver);
    if (arguments.len != 2) return error.TypeError;
    var input: ?[]const u8 = null;
    switch (arguments[0].value) {
        .null => {},
        .typed_array => |array| input = array.bytes,
        else => return error.TypeError,
    }
    const options = switch (arguments[1].value) {
        .dictionary => |dictionary| DecodeOpts{ .stream = dictionaryBoolean(dictionary, "stream", false) catch |err| return err },
        .null => DecodeOpts{},
        else => return error.TypeError,
    };
    const decoded = state.instance.decode(input, options) catch |err| return WebIDLAdapter.conversionFailure(err);
    const units = utf8ToUtf16(state.adapter.local, decoded) catch |err| return WebIDLAdapter.conversionFailure(err);
    return .{ .kind = .usv_string, .value = .{ .usv_string = units } };
}

fn constructorCallback(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();
    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    if (!info.isConstructCall()) {
        bindingFailure(&caller.local, info, error.TypeError);
        return;
    }
    var adapter = WebIDLAdapter.forInterface(TextDecoder, &caller.local);
    var state = ConstructorState{ .adapter = &adapter, .this_handle = info.getThis() };
    const host = adapter.host();
    const binding = generated.make_init(&host, @ptrCast(&state), caller.local.call_arena, nativeConstruct);
    const arguments = bindingArguments(&caller.local, info) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    const result = binding.invokeConstructor(arguments) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    info.getReturnValue().set(adapter.fromBindingValue(result));
}

fn getterCallback(comptime makeBinding: anytype, comptime nativeGetter: idl.binding.NativeGetter, handle: ?*const js.v8.FunctionCallbackInfo) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();
    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter.forInterface(TextDecoder, &caller.local);
    const instance = TaggedOpaque.fromJS(*TextDecoder, info.getThis()) catch {
        bindingFailure(&caller.local, info, error.TypeError);
        return;
    };
    var state = CallbackState{ .adapter = &adapter, .instance = instance };
    const host = adapter.host();
    const binding = makeBinding(&host, @ptrCast(&state), caller.local.call_arena, nativeGetter, null);
    const result = binding.getAttribute(receiverValue(&caller.local, info)) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    info.getReturnValue().set(adapter.fromBindingValue(result));
}

fn encodingGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    getterCallback(generated.make_encoding, nativeGetEncoding, handle);
}
fn fatalGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    getterCallback(generated.make_fatal, nativeGetFatal, handle);
}
fn ignoreBOMGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    getterCallback(generated.make_ignoreBOM, nativeGetIgnoreBOM, handle);
}

fn decodeCallback(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();
    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter.forInterface(TextDecoder, &caller.local);
    var state = CallbackState{ .adapter = &adapter, .instance = TaggedOpaque.fromJS(*TextDecoder, info.getThis()) catch {
        bindingFailure(&caller.local, info, error.TypeError);
        return;
    } };
    const host = adapter.host();
    const binding = generated.make_decode(&host, @ptrCast(&state), caller.local.call_arena, nativeDecode);
    const arguments = bindingArguments(&caller.local, info) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    const result = binding.invokeMethod(receiverValue(&caller.local, info), arguments) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    info.getReturnValue().set(adapter.fromBindingValue(result));
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(TextDecoder);

    pub const Meta = struct {
        pub const name = "TextDecoder";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = js.bridge.Constructor{ .arity = 2, .func = constructorCallback };
    pub const decode = js.bridge.Function{ .static = false, .arity = 2, .func = decodeCallback };
    pub const encoding = js.bridge.Accessor{ .getter = encodingGetter };
    pub const fatal = js.bridge.Accessor{ .getter = fatalGetter };
    pub const ignoreBOM = js.bridge.Accessor{ .getter = ignoreBOMGetter };
};

const testing = @import("../../../testing/testing.zig");
test "WebApi: TextDecoder" {
    try testing.htmlRunner("regression/text_decoder_generated_binding.html", .{});
}
