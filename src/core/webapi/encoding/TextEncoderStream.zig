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
const Caller = js.Caller;
const TaggedOpaque = @import("../../js/TaggedOpaque.zig");
const WebIDLAdapter = @import("../../js/WebIDLAdapter.zig");
const generated = @import("../../js/webidl_native.zig").generated.TextEncoderStream;

const ReadableStream = @import("../streams/ReadableStream.zig");
const WritableStream = @import("../streams/WritableStream.zig");
const TransformStream = @import("../streams/TransformStream.zig");

const Execution = js.Execution;

const TextEncoderStream = @This();

const CallbackState = struct {
    adapter: *WebIDLAdapter,
    instance: *TextEncoderStream,
};

const ConstructorState = struct {
    adapter: *WebIDLAdapter,
    this_handle: *const js.v8.Object,
};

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

fn nativeConstruct(userdata: *anyopaque, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *ConstructorState = @ptrCast(@alignCast(userdata));
    if (arguments.len != 0) return error.TypeError;
    const instance = TextEncoderStream.init(&state.adapter.local.ctx.execution) catch |err| return WebIDLAdapter.conversionFailure(err);
    const object = state.adapter.local.mapZigInstanceToJs(state.this_handle, instance) catch |err| return WebIDLAdapter.conversionFailure(err);
    return .{ .kind = .object, .value = .{ .object = state.adapter.toBindingValue(object.toValue()) } };
}

fn nativeGetEncoding(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *CallbackState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextEncoderStream, receiver);
    return .{ .kind = .dom_string, .value = .{ .dom_string = &.{ 'u', 't', 'f', '-', '8' } } };
}

fn nativeGetReadable(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *CallbackState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextEncoderStream, receiver);
    const object = state.adapter.local.mapZigInstanceToJs(null, state.instance.getReadable()) catch |err| return WebIDLAdapter.conversionFailure(err);
    return .{ .kind = .interface, .value = .{ .interface = .{ .value = state.adapter.toBindingValue(object.toValue()) } } };
}

fn nativeGetWritable(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *CallbackState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextEncoderStream, receiver);
    const object = state.adapter.local.mapZigInstanceToJs(null, state.instance.getWritable()) catch |err| return WebIDLAdapter.conversionFailure(err);
    return .{ .kind = .interface, .value = .{ .interface = .{ .value = state.adapter.toBindingValue(object.toValue()) } } };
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
    var adapter = WebIDLAdapter.forInterface(TextEncoderStream, &caller.local);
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
    var adapter = WebIDLAdapter.forInterface(TextEncoderStream, &caller.local);
    const instance = TaggedOpaque.fromJS(*TextEncoderStream, info.getThis()) catch {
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

fn readableGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    getterCallback(generated.make_readable, nativeGetReadable, handle);
}

fn writableGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    getterCallback(generated.make_writable, nativeGetWritable, handle);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(TextEncoderStream);

    pub const Meta = struct {
        pub const name = "TextEncoderStream";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = js.bridge.Constructor{ .arity = 0, .func = constructorCallback };
    pub const encoding = js.bridge.Accessor{ .getter = encodingGetter };
    pub const readable = js.bridge.Accessor{ .getter = readableGetter };
    pub const writable = js.bridge.Accessor{ .getter = writableGetter };
};

const testing = @import("../../../testing/testing.zig");
test "WebApi: TextEncoderStream" {
    try testing.htmlRunner("regression/text_encoder_stream_generated_binding.html", .{});
}
