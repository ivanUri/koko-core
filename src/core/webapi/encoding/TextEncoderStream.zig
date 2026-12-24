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

const idl = @import("koko_idl");
const js = @import("../../js/js.zig");
const WebIDLAdapter = @import("../../js/WebIDLAdapter.zig");
const IdlHost = @import("../../js/WebIDLHost.zig");
const generated = @import("../../js/webidl_native.zig").generated.TextEncoderStream;

const ReadableStream = @import("../streams/ReadableStream.zig");
const WritableStream = @import("../streams/WritableStream.zig");
const TransformStream = @import("../streams/TransformStream.zig");

const Execution = js.Execution;

const TextEncoderStream = @This();

_transform: *TransformStream,

pub fn init(exec: *const Execution) !TextEncoderStream {
    const transform = try TransformStream.initWithZigTransform(&encodeTransform, null, exec);
    return .{
        ._transform = transform,
    };
}

fn encodeTransform(controller: *TransformStream.DefaultController, chunk: js.Value) !void {
    // chunk should be a JS string; encode it as UTF-8 bytes (Uint8Array)
    const str = chunk.isString() orelse return error.InvalidChunk;
    const slice = try str.toSlice();
    try controller.enqueue(.{ .uint8array = .{ .values = slice } });
}

pub fn getReadable(self: *const TextEncoderStream) *ReadableStream {
    return self._transform.getReadable();
}

pub fn getWritable(self: *const TextEncoderStream) *WritableStream {
    return self._transform.getWritable();
}

fn nativeConstruct(userdata: *anyopaque, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Construct = @ptrCast(@alignCast(userdata));
    if (arguments.len != 0) return error.TypeError;
    const instance = TextEncoderStream.init(&state.adapter.local.ctx.execution) catch |err| return WebIDLAdapter.conversionFailure(err);
    return IdlHost.constructed(state, instance);
}

fn nativeGetEncoding(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Instance(TextEncoderStream) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextEncoderStream, receiver);
    return .{ .kind = .dom_string, .value = .{ .dom_string = &.{ 'u', 't', 'f', '-', '8' } } };
}

fn nativeGetReadable(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Instance(TextEncoderStream) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextEncoderStream, receiver);
    return IdlHost.interface(state.adapter, state.instance.getReadable());
}

fn nativeGetWritable(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Instance(TextEncoderStream) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextEncoderStream, receiver);
    return IdlHost.interface(state.adapter, state.instance.getWritable());
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(TextEncoderStream);

    pub const Meta = struct {
        pub const name = "TextEncoderStream";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = js.bridge.Constructor{ .arity = 0, .func = IdlHost.constructor(TextEncoderStream, generated.make_init, nativeConstruct) };
    pub const encoding = js.bridge.Accessor{ .getter = IdlHost.getter(TextEncoderStream, generated.make_encoding, nativeGetEncoding) };
    pub const readable = js.bridge.Accessor{ .getter = IdlHost.getter(TextEncoderStream, generated.make_readable, nativeGetReadable) };
    pub const writable = js.bridge.Accessor{ .getter = IdlHost.getter(TextEncoderStream, generated.make_writable, nativeGetWritable) };
};

const testing = @import("../../../testing/testing.zig");
test "WebApi: TextEncoderStream" {
    try testing.htmlRunner("regression/text_encoder_stream_generated_binding.html", .{});
}
