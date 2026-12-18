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
const WebIDLAdapter = @import("../../js/WebIDLAdapter.zig");
const generated = @import("../../js/webidl_native.zig").generated.TextEncoder;

const TextEncoder = @This();
_pad: bool = false,

pub fn init() TextEncoder {
    return .{};
}

pub fn getEncoding(_: *const TextEncoder) []const u8 {
    return "utf-8";
}

pub fn encode(_: *const TextEncoder, v_: ?js.Value) !js.TypedArray(u8) {
    const v = v_ orelse return .{ .values = "" };

    if (v.isUndefined()) {
        return .{ .values = "" };
    }

    return .{ .values = try js.WebIDLString.usvString(v) };
}

fn encodeIntoWithLocal(source: []const u8, destination: js.TypedArray(u8), local: *const js.Local) !js.Value {
    var read: usize = 0;
    var written: usize = 0;
    var i: usize = 0;
    const output = @constCast(destination.values);

    while (i < source.len) {
        const cp_len = std.unicode.utf8ByteSequenceLength(source[i]) catch 1;
        if (i + cp_len > source.len) break;
        const cp = std.unicode.utf8Decode(source[i .. i + cp_len]) catch 0xFFFD;
        const utf8_len: usize = if (cp <= 0x7f) 1 else if (cp <= 0x7ff) 2 else if (cp <= 0xffff) 3 else 4;
        if (written + utf8_len > output.len) break;
        @memcpy(output[written .. written + utf8_len], source[i .. i + cp_len]);
        written += utf8_len;
        read += if (cp > 0xffff) 2 else 1;
        i += cp_len;
    }

    const result = local.newObject();
    _ = try result.set("read", read, .{});
    _ = try result.set("written", written, .{});
    return result.toValue();
}

/// Encode a string into an existing Uint8Array without allocating a second
/// buffer. `read` is measured in UTF-16 code units while `written` is the
/// number of UTF-8 bytes copied, matching the Encoding Standard contract.
pub fn encodeInto(_: *const TextEncoder, source: []const u8, destination: js.TypedArray(u8), exec: *const js.Execution) !js.Value {
    const local = exec.context.local orelse return error.JsEntryIllegal;
    return encodeIntoWithLocal(source, destination, local);
}

// Convert through Caller before resolving the destination argument. Keep the
// native encodeInto implementation available to internal Zig callers.
fn encodeIntoWebIDL(self: *const TextEncoder, source: js.USVString, destination: js.TypedArray(u8), exec: *const js.Execution) !js.Value {
    return self.encodeInto(source.value, destination, exec);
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

const CallbackState = struct {
    adapter: *WebIDLAdapter,
};

const ConstructorState = struct {
    adapter: *WebIDLAdapter,
    this_handle: *const js.v8.Object,
};

fn nativeConstruct(userdata: *anyopaque, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *ConstructorState = @ptrCast(@alignCast(userdata));
    if (arguments.len != 0) return error.TypeError;
    const this_value = js.Value{ .local = state.adapter.local, .handle = @ptrCast(state.this_handle) };
    return .{ .kind = .object, .value = .{ .object = state.adapter.toBindingValue(this_value) } };
}

fn nativeGetEncoding(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *CallbackState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextEncoder, receiver);
    return .{ .kind = .dom_string, .value = .{ .string = "utf-8" } };
}

fn nativeEncode(userdata: *anyopaque, receiver: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *CallbackState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextEncoder, receiver);
    const input = if (arguments.len == 0 or
        (arguments[0].source != null and state.adapter.fromBindingValue(arguments[0].source.?).isUndefined()))
        ""
    else switch (arguments[0].value) {
        .string => |value| value,
        else => return error.TypeError,
    };
    const js_value = state.adapter.local.zigValueToJs(js.TypedArray(u8){ .values = input }, .{}) catch return error.Exception;
    return .{ .kind = .typed_array_u8, .value = .{ .object = state.adapter.toBindingValue(js_value) } };
}

fn nativeEncodeInto(userdata: *anyopaque, receiver: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *CallbackState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(TextEncoder, receiver);
    if (arguments.len != 2 or arguments[0].kind != .usv_string or arguments[1].kind != .typed_array_u8) return error.TypeError;
    const source = switch (arguments[0].value) {
        .string => |value| value,
        else => return error.TypeError,
    };
    const destination_value = switch (arguments[1].value) {
        .object => |value| state.adapter.fromBindingValue(value),
        else => return error.TypeError,
    };
    const destination = destination_value.toZig(js.TypedArray(u8)) catch return error.TypeError;
    const result = encodeIntoWithLocal(source, destination, state.adapter.local) catch return error.Exception;
    return .{ .kind = .object, .value = .{ .object = state.adapter.toBindingValue(result) } };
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
    var adapter = WebIDLAdapter{ .local = &caller.local };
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

fn encodingGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();
    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter{ .local = &caller.local };
    var state = CallbackState{ .adapter = &adapter };
    const host = adapter.host();
    const binding = generated.make_encoding(&host, @ptrCast(&state), caller.local.call_arena, nativeGetEncoding, null);
    const result = binding.getAttribute(receiverValue(&caller.local, info)) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    info.getReturnValue().set(adapter.fromBindingValue(result));
}

fn encodeCallback(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();
    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter{ .local = &caller.local };
    var state = CallbackState{ .adapter = &adapter };
    const host = adapter.host();
    const binding = generated.make_encode(&host, @ptrCast(&state), caller.local.call_arena, nativeEncode);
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

fn encodeIntoCallback(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();
    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter{ .local = &caller.local };
    var state = CallbackState{ .adapter = &adapter };
    const host = adapter.host();
    const binding = generated.make_encodeInto(&host, @ptrCast(&state), caller.local.call_arena, nativeEncodeInto);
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
    pub const bridge = js.Bridge(TextEncoder);

    pub const Meta = struct {
        pub const name = "TextEncoder";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const empty_with_no_proto = true;
    };

    pub const constructor = js.bridge.Constructor{ .arity = 0, .func = constructorCallback };
    pub const encode = js.bridge.Function{ .static = false, .arity = 1, .func = encodeCallback };
    pub const encodeInto = js.bridge.Function{ .static = false, .arity = 2, .func = encodeIntoCallback };
    pub const encoding = js.bridge.Accessor{ .getter = encodingGetter };
};

const testing = @import("../../../testing/testing.zig");
test "WebApi: TextEncoder" {
    try testing.htmlRunner("encoding/text_encoder.html", .{});
}

test "WebApi: native WebIDL string conversions" {
    try testing.htmlRunner("regression/webidl_string_conversion.html", .{});
}

test "V8 migration: generated TextEncoder binding executes through Core" {
    try testing.htmlRunner("regression/text_encoder_generated_binding.html", .{});
}
