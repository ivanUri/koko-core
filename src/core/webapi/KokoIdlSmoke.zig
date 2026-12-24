//! Runtime smoke surface for the generated koko-idl executable binding path.
//!
//! This intentionally small interface is registered last in ApiRegistry. It
//! exercises constructor, method, boolean attribute, borrowed handles, brand
//! checks and Core's normal V8 exception path without changing a production
//! Web API implementation.

const idl = @import("koko_idl");
const generated = @import("../js/webidl_native.zig").generated_smoke;
const js = @import("../js/js.zig");
const Caller = js.Caller;
const TaggedOpaque = @import("../js/TaggedOpaque.zig");
const WebIDLAdapter = @import("../js/WebIDLAdapter.zig");

const KokoIdlSmoke = @This();

const v8 = js.v8;

name: []const u16,
enabled: bool = false,

const ConstructorState = struct {
    adapter: *WebIDLAdapter,
    this_handle: *const v8.Object,
};

const InstanceState = struct {
    adapter: *WebIDLAdapter,
    instance: *KokoIdlSmoke,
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

fn nativeConstruct(userdata: *anyopaque, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *ConstructorState = @ptrCast(@alignCast(userdata));
    if (arguments.len != 1 or arguments[0].kind != .dom_string) return error.TypeError;

    const name = switch (arguments[0].value) {
        .dom_string => |value| value,
        else => return error.TypeError,
    };
    const stored_name = state.adapter.local.ctx.arena.dupe(u16, name) catch return error.OutOfMemory;
    const instance = state.adapter.local.ctx.arena.create(KokoIdlSmoke) catch return error.OutOfMemory;
    instance.* = .{ .name = stored_name };

    const object = state.adapter.local.mapZigInstanceToJs(state.this_handle, instance) catch return error.Exception;
    return .{
        .kind = .object,
        .value = .{ .object = state.adapter.toBindingValue(object.toValue()) },
    };
}

fn nativeAdd(userdata: *anyopaque, receiver: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *InstanceState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(KokoIdlSmoke, receiver);
    if (arguments.len != 2 or arguments[0].kind != .long or arguments[1].kind != .long) return error.TypeError;
    return .{
        .kind = .long,
        .value = .{ .long = arguments[0].value.long +% arguments[1].value.long },
    };
}

fn nativeEchoBigInt(userdata: *anyopaque, receiver: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *InstanceState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(KokoIdlSmoke, receiver);
    if (arguments.len != 1) return error.TypeError;
    const input = switch (arguments[0].value) {
        .bigint => |value| value,
        else => return error.TypeError,
    };
    const allocator = state.adapter.local.ctx.env.allocator;
    const limbs = allocator.dupe(u64, input.limbs) catch return error.OutOfMemory;
    return .{
        .kind = .bigint,
        .value = .{ .bigint = .{
            .negative = input.negative,
            .limbs = limbs,
            .allocator = allocator,
        } },
    };
}

fn nativeGetName(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *InstanceState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(KokoIdlSmoke, receiver);
    return .{ .kind = .dom_string, .value = .{ .dom_string = state.instance.name } };
}

fn nativeGetEnabled(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *InstanceState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(KokoIdlSmoke, receiver);
    return .{ .kind = .boolean, .value = .{ .boolean = state.instance.enabled } };
}

fn nativeSetEnabled(userdata: *anyopaque, receiver: idl.binding.Value, value: *const idl.binding.NativeValue) idl.binding.Error!void {
    const state: *InstanceState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(KokoIdlSmoke, receiver);
    if (value.kind != .boolean) return error.TypeError;
    state.instance.enabled = value.value.boolean;
}

fn nativeTypedArrayByteLength(userdata: *anyopaque, receiver: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *InstanceState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(KokoIdlSmoke, receiver);
    if (arguments.len != 1) return error.TypeError;
    const length = switch (arguments[0].value) {
        .typed_array => |item| item.byte_length,
        else => return error.TypeError,
    };
    return .{ .kind = .long, .value = .{ .long = @intCast(length) } };
}

fn nativeBufferSourceByteLength(userdata: *anyopaque, receiver: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *InstanceState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(KokoIdlSmoke, receiver);
    if (arguments.len != 1) return error.TypeError;
    const length = switch (arguments[0].value) {
        .buffer_source => |item| item.byte_length,
        else => return error.TypeError,
    };
    return .{ .kind = .long, .value = .{ .long = @intCast(length) } };
}

fn constructorCallback(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();

    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    if (!info.isConstructCall()) {
        bindingFailure(&caller.local, info, error.TypeError);
        return;
    }

    var adapter = WebIDLAdapter.forInterface(KokoIdlSmoke, &caller.local);
    const host = adapter.host();
    var state = ConstructorState{ .adapter = &adapter, .this_handle = info.getThis() };
    const binding = generated.KokoIdlSmoke.make_init(&host, @ptrCast(&state), caller.local.call_arena, nativeConstruct);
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

fn addCallback(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();

    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter.forInterface(KokoIdlSmoke, &caller.local);
    const instance = TaggedOpaque.fromJS(*KokoIdlSmoke, info.getThis()) catch {
        bindingFailure(&caller.local, info, error.TypeError);
        return;
    };
    const host = adapter.host();
    var state = InstanceState{ .adapter = &adapter, .instance = instance };
    const binding = generated.KokoIdlSmoke.make_add(&host, @ptrCast(&state), caller.local.call_arena, nativeAdd);
    const arguments = bindingArguments(&caller.local, info) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    const receiver = receiverValue(&caller.local, info);
    const result = binding.invokeMethod(receiver, arguments) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    info.getReturnValue().set(adapter.fromBindingValue(result));
}

fn echoBigIntCallback(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();

    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter.forInterface(KokoIdlSmoke, &caller.local);
    const instance = TaggedOpaque.fromJS(*KokoIdlSmoke, info.getThis()) catch {
        bindingFailure(&caller.local, info, error.TypeError);
        return;
    };
    const host = adapter.host();
    var state = InstanceState{ .adapter = &adapter, .instance = instance };
    const binding = generated.KokoIdlSmoke.make_echoBigInt(&host, @ptrCast(&state), caller.local.call_arena, nativeEchoBigInt);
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

fn typedArrayByteLengthCallback(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();

    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter.forInterface(KokoIdlSmoke, &caller.local);
    const instance = TaggedOpaque.fromJS(*KokoIdlSmoke, info.getThis()) catch {
        bindingFailure(&caller.local, info, error.TypeError);
        return;
    };
    const host = adapter.host();
    var state = InstanceState{ .adapter = &adapter, .instance = instance };
    const binding = generated.KokoIdlSmoke.make_typedArrayByteLength(&host, @ptrCast(&state), caller.local.call_arena, nativeTypedArrayByteLength);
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

fn bufferSourceByteLengthCallback(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();

    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter.forInterface(KokoIdlSmoke, &caller.local);
    const instance = TaggedOpaque.fromJS(*KokoIdlSmoke, info.getThis()) catch {
        bindingFailure(&caller.local, info, error.TypeError);
        return;
    };
    const host = adapter.host();
    var state = InstanceState{ .adapter = &adapter, .instance = instance };
    const binding = generated.KokoIdlSmoke.make_bufferSourceByteLength(&host, @ptrCast(&state), caller.local.call_arena, nativeBufferSourceByteLength);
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

fn nameGetter(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();

    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter.forInterface(KokoIdlSmoke, &caller.local);
    const instance = TaggedOpaque.fromJS(*KokoIdlSmoke, info.getThis()) catch {
        bindingFailure(&caller.local, info, error.TypeError);
        return;
    };
    const host = adapter.host();
    var state = InstanceState{ .adapter = &adapter, .instance = instance };
    const binding = generated.KokoIdlSmoke.make_name(&host, @ptrCast(&state), caller.local.call_arena, nativeGetName, null);
    const result = binding.getAttribute(receiverValue(&caller.local, info)) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    info.getReturnValue().set(adapter.fromBindingValue(result));
}

fn enabledGetter(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();

    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter.forInterface(KokoIdlSmoke, &caller.local);
    const instance = TaggedOpaque.fromJS(*KokoIdlSmoke, info.getThis()) catch {
        bindingFailure(&caller.local, info, error.TypeError);
        return;
    };
    const host = adapter.host();
    var state = InstanceState{ .adapter = &adapter, .instance = instance };
    const binding = generated.KokoIdlSmoke.make_enabled(&host, @ptrCast(&state), caller.local.call_arena, nativeGetEnabled, nativeSetEnabled);
    const result = binding.getAttribute(receiverValue(&caller.local, info)) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    info.getReturnValue().set(adapter.fromBindingValue(result));
}

fn enabledSetter(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();

    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter.forInterface(KokoIdlSmoke, &caller.local);
    const instance = TaggedOpaque.fromJS(*KokoIdlSmoke, info.getThis()) catch {
        bindingFailure(&caller.local, info, error.TypeError);
        return;
    };
    const host = adapter.host();
    var state = InstanceState{ .adapter = &adapter, .instance = instance };
    const binding = generated.KokoIdlSmoke.make_enabled(&host, @ptrCast(&state), caller.local.call_arena, nativeGetEnabled, nativeSetEnabled);
    const raw_value = info.getArg(0, &caller.local);
    const value = adapter.toBindingValue(raw_value);
    binding.setAttribute(receiverValue(&caller.local, info), value) catch |err| {
        bindingFailure(&caller.local, info, err);
    };
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(KokoIdlSmoke);
    pub const Meta = struct {
        pub const name = "KokoIdlSmoke";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = js.bridge.Constructor{ .arity = 1, .func = constructorCallback };
    pub const name = js.bridge.Accessor{ .getter = nameGetter };
    pub const enabled = js.bridge.Accessor{ .getter = enabledGetter, .setter = enabledSetter };
    pub const add = js.bridge.Function{ .static = false, .arity = 2, .func = addCallback };
    pub const echoBigInt = js.bridge.Function{ .static = false, .arity = 1, .func = echoBigIntCallback };
    pub const typedArrayByteLength = js.bridge.Function{ .static = false, .arity = 1, .func = typedArrayByteLengthCallback };
    pub const bufferSourceByteLength = js.bridge.Function{ .static = false, .arity = 1, .func = bufferSourceByteLengthCallback };
};

const testing = @import("../../testing/testing.zig");

test "koko_idl_generated_binding: generated koko-idl binding executes through Core" {
    try testing.htmlRunner("regression/koko_idl_generated_binding.html", .{});
}
