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
const js = @import("../../js/js.zig");
const WebIDLAdapter = @import("../../js/WebIDLAdapter.zig");
const IdlHost = @import("../../js/WebIDLHost.zig");
const generated = @import("../../js/webidl_native.zig").generated.TextDecoderStream;

const ReadableStream = @import("../streams/ReadableStream.zig");
const WritableStream = @import("../streams/WritableStream.zig");
const TransformStream = @import("../streams/TransformStream.zig");

const Execution = js.Execution;

const TextDecoderStream = @This();

_transform: *TransformStream,
_fatal: bool,
_ignore_bom: bool,

const Label = enum {
    utf8,
    @"utf-8",
    @"unicode-1-1-utf-8",
};

const InitOpts = struct {
    fatal: bool = false,
    ignoreBOM: bool = false,
};

pub fn init(label_: ?[]const u8, opts_: ?InitOpts, exec: *const Execution) !TextDecoderStream {
    if (label_) |label| {
        _ = std.meta.stringToEnum(Label, label) orelse return error.RangeError;
    }

    const opts = opts_ orelse InitOpts{};
    const decodeFn: TransformStream.ZigTransformFn = blk: {
        if (opts.ignoreBOM) {
            break :blk struct {
                fn decode(controller: *TransformStream.DefaultController, chunk: js.Value) !void {
                    return decodeTransform(controller, chunk, true);
                }
            }.decode;
        } else {
            break :blk struct {
                fn decode(controller: *TransformStream.DefaultController, chunk: js.Value) !void {
                    return decodeTransform(controller, chunk, false);
                }
            }.decode;
        }
    };

    const transform = try TransformStream.initWithZigTransform(decodeFn, null, exec);

    return .{
        ._transform = transform,
        ._fatal = opts.fatal,
        ._ignore_bom = opts.ignoreBOM,
    };
}

fn decodeTransform(controller: *TransformStream.DefaultController, chunk: js.Value, ignoreBOM: bool) !void {
    // chunk should be a Uint8Array; decode it as UTF-8 string
    const typed_array = try chunk.toZig(js.TypedArray(u8));
    var input = typed_array.values;

    // Strip UTF-8 BOM if present
    if (ignoreBOM == false and std.mem.startsWith(u8, input, &.{ 0xEF, 0xBB, 0xBF })) {
        input = input[3..];
    }

    // Per spec, empty chunks produce no output
    if (input.len == 0) return;

    try controller.enqueue(.{ .string = input });
}

pub fn getReadable(self: *const TextDecoderStream) *ReadableStream {
    return self._transform.getReadable();
}

pub fn getWritable(self: *const TextDecoderStream) *WritableStream {
    return self._transform.getWritable();
}

pub fn getFatal(self: *const TextDecoderStream) bool {
    return self._fatal;
}

pub fn getIgnoreBOM(self: *const TextDecoderStream) bool {
    return self._ignore_bom;
}

fn nativeConstruct(userdata: *anyopaque, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Construct = @ptrCast(@alignCast(userdata));
    if (arguments.len != 2) return error.TypeError;
    const label_units = switch (arguments[0].value) {
        .dom_string => |units| units,
        else => return error.TypeError,
    };
    var label: ?[]const u8 = null;
    if (label_units.len != 0) {
        if (std.mem.eql(u16, label_units, &.{ 'u', 't', 'f', '-', '8' })) {
            label = "utf-8";
        } else if (std.mem.eql(u16, label_units, &.{ 'u', 'n', 'i', 'c', 'o', 'd', 'e', '-', '1', '-', '1', '-', 'u', 't', 'f', '-', '8' })) {
            label = "unicode-1-1-utf-8";
        } else return error.RangeError;
    }
    var opts = InitOpts{};
    switch (arguments[1].value) {
        .dictionary => |dictionary| for (dictionary.fields) |field| {
            if (!field.present) continue;
            const boolean = switch (field.value.value) {
                .boolean => |value| value,
                else => return error.TypeError,
            };
            if (std.mem.eql(u8, field.name, "fatal")) opts.fatal = boolean else if (std.mem.eql(u8, field.name, "ignoreBOM")) opts.ignoreBOM = boolean;
        },
        else => return error.TypeError,
    }
    const instance = TextDecoderStream.init(label, opts, &state.adapter.local.ctx.execution) catch |err| return WebIDLAdapter.conversionFailure(err);
    return IdlHost.constructed(state, instance);
}

fn nativeGetEncoding(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Instance(TextDecoderStream) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoderStream, receiver);
    return .{ .kind = .dom_string, .value = .{ .dom_string = &.{ 'u', 't', 'f', '-', '8' } } };
}

fn nativeGetReadable(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Instance(TextDecoderStream) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoderStream, receiver);
    return IdlHost.interface(state.adapter, state.instance.getReadable());
}

fn nativeGetWritable(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Instance(TextDecoderStream) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoderStream, receiver);
    return IdlHost.interface(state.adapter, state.instance.getWritable());
}

fn nativeGetFatal(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Instance(TextDecoderStream) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoderStream, receiver);
    return .{ .kind = .boolean, .value = .{ .boolean = state.instance.getFatal() } };
}

fn nativeGetIgnoreBOM(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Instance(TextDecoderStream) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoderStream, receiver);
    return .{ .kind = .boolean, .value = .{ .boolean = state.instance.getIgnoreBOM() } };
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(TextDecoderStream);

    pub const Meta = struct {
        pub const name = "TextDecoderStream";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = js.bridge.Constructor{ .arity = 0, .func = IdlHost.constructor(TextDecoderStream, generated.make_init, nativeConstruct) };
    pub const encoding = js.bridge.Accessor{ .getter = IdlHost.getter(TextDecoderStream, generated.make_encoding, nativeGetEncoding) };
    pub const readable = js.bridge.Accessor{ .getter = IdlHost.getter(TextDecoderStream, generated.make_readable, nativeGetReadable) };
    pub const writable = js.bridge.Accessor{ .getter = IdlHost.getter(TextDecoderStream, generated.make_writable, nativeGetWritable) };
    pub const fatal = js.bridge.Accessor{ .getter = IdlHost.getter(TextDecoderStream, generated.make_fatal, nativeGetFatal) };
    pub const ignoreBOM = js.bridge.Accessor{ .getter = IdlHost.getter(TextDecoderStream, generated.make_ignoreBOM, nativeGetIgnoreBOM) };
};

const testing = @import("../../../testing/testing.zig");
test "WebApi: TextDecoderStream" {
    try testing.htmlRunner("regression/text_decoder_stream_generated_binding.html", .{});
}
