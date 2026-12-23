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
const Caller = js.Caller;
const TaggedOpaque = @import("../../js/TaggedOpaque.zig");
const WebIDLAdapter = @import("../../js/WebIDLAdapter.zig");
const generated = @import("../../js/webidl_native.zig").generated.TextDecoderStream;

const ReadableStream = @import("../streams/ReadableStream.zig");
const WritableStream = @import("../streams/WritableStream.zig");
const TransformStream = @import("../streams/TransformStream.zig");

const Execution = js.Execution;

const TextDecoderStream = @This();

const CallbackState = struct {
    adapter: *WebIDLAdapter,
    instance: *TextDecoderStream,
};

const ConstructorState = struct {
    adapter: *WebIDLAdapter,
    this_handle: *const js.v8.Object,
};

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
    const object = state.adapter.local.mapZigInstanceToJs(state.this_handle, instance) catch |err| return WebIDLAdapter.conversionFailure(err);
    return .{ .kind = .object, .value = .{ .object = state.adapter.toBindingValue(object.toValue()) } };
}

fn nativeGetEncoding(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *CallbackState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoderStream, receiver);
    return .{ .kind = .dom_string, .value = .{ .dom_string = &.{ 'u', 't', 'f', '-', '8' } } };
}

fn nativeGetReadable(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *CallbackState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoderStream, receiver);
    const object = state.adapter.local.mapZigInstanceToJs(null, state.instance.getReadable()) catch |err| return WebIDLAdapter.conversionFailure(err);
    return .{ .kind = .interface, .value = .{ .interface = .{ .value = state.adapter.toBindingValue(object.toValue()) } } };
}

fn nativeGetWritable(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *CallbackState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoderStream, receiver);
    const object = state.adapter.local.mapZigInstanceToJs(null, state.instance.getWritable()) catch |err| return WebIDLAdapter.conversionFailure(err);
    return .{ .kind = .interface, .value = .{ .interface = .{ .value = state.adapter.toBindingValue(object.toValue()) } } };
}

fn nativeGetFatal(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *CallbackState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoderStream, receiver);
    return .{ .kind = .boolean, .value = .{ .boolean = state.instance.getFatal() } };
}

fn nativeGetIgnoreBOM(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *CallbackState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextDecoderStream, receiver);
    return .{ .kind = .boolean, .value = .{ .boolean = state.instance.getIgnoreBOM() } };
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
    var adapter = WebIDLAdapter.forInterface(TextDecoderStream, &caller.local);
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
    var adapter = WebIDLAdapter.forInterface(TextDecoderStream, &caller.local);
    const instance = TaggedOpaque.fromJS(*TextDecoderStream, info.getThis()) catch {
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
fn fatalGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    getterCallback(generated.make_fatal, nativeGetFatal, handle);
}
fn ignoreBOMGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    getterCallback(generated.make_ignoreBOM, nativeGetIgnoreBOM, handle);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(TextDecoderStream);

    pub const Meta = struct {
        pub const name = "TextDecoderStream";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = js.bridge.Constructor{ .arity = 0, .func = constructorCallback };
    pub const encoding = js.bridge.Accessor{ .getter = encodingGetter };
    pub const readable = js.bridge.Accessor{ .getter = readableGetter };
    pub const writable = js.bridge.Accessor{ .getter = writableGetter };
    pub const fatal = js.bridge.Accessor{ .getter = fatalGetter };
    pub const ignoreBOM = js.bridge.Accessor{ .getter = ignoreBOMGetter };
};

const testing = @import("../../../testing/testing.zig");
test "WebApi: TextDecoderStream" {
    try testing.htmlRunner("regression/text_decoder_stream_generated_binding.html", .{});
}
