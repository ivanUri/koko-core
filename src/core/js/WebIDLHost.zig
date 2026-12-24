//! Shared Core glue for generated koko-idl bindings: V8 callback trampolines,
//! receiver checks and the string/object shapes native implementations return.
//! Interfaces supply only their native functions.

const std = @import("std");
const idl = @import("koko_idl");
const js = @import("js.zig");
const Caller = js.Caller;
const TaggedOpaque = @import("TaggedOpaque.zig");
const Adapter = @import("WebIDLAdapter.zig");
const binding = idl.binding;
const v8 = js.v8;

pub const Callback = *const fn (?*const v8.FunctionCallbackInfo) callconv(.c) void;

/// `userdata` of a constructor binding.
pub const Construct = struct {
    adapter: *Adapter,
    this_handle: *const v8.Object,
};

/// `userdata` of an attribute or regular operation binding. Static operations
/// receive the `*Adapter` itself.
pub fn Instance(comptime T: type) type {
    return struct {
        adapter: *Adapter,
        instance: *T,
    };
}

pub fn require(comptime T: type, userdata: *anyopaque, receiver: binding.Value) binding.Error!*Instance(T) {
    const state: *Instance(T) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(T, receiver);
    return state;
}

pub fn utf16ToUtf8(local: *const js.Local, units: []const u16) binding.Error![]const u8 {
    return idl.strings.utf16ToUtf8(local.call_arena, units, .utf8) catch |err| Adapter.conversionFailure(err);
}

pub fn utf8ToUtf16(local: *const js.Local, bytes: []const u8) binding.Error![]u16 {
    return std.unicode.utf8ToUtf16LeAlloc(local.call_arena, bytes) catch |err| switch (err) {
        error.OutOfMemory => error.OutOfMemory,
        else => error.TypeError,
    };
}

pub fn string(local: *const js.Local, bytes: []const u8, kind: binding.ConversionKind) binding.Error!binding.NativeValue {
    const units = try utf8ToUtf16(local, bytes);
    return .{ .kind = kind, .value = if (kind == .dom_string) .{ .dom_string = units } else .{ .usv_string = units } };
}

/// Wrap a native instance. `this_handle` is set only for constructors.
pub fn wrap(adapter: *const Adapter, this_handle: ?*const v8.Object, instance: anytype) binding.Error!binding.Value {
    const object = adapter.local.mapZigInstanceToJs(this_handle, instance) catch |err| return Adapter.conversionFailure(err);
    return adapter.toBindingValue(object.toValue());
}

pub fn constructed(state: *const Construct, instance: anytype) binding.Error!binding.NativeValue {
    return .{ .kind = .object, .value = .{ .object = try wrap(state.adapter, state.this_handle, instance) } };
}

pub fn interface(adapter: *const Adapter, instance: anytype) binding.Error!binding.NativeValue {
    return .{ .kind = .interface, .value = .{ .interface = .{ .value = try wrap(adapter, null, instance) } } };
}

fn fail(local: *const js.Local, info: Caller.FunctionCallbackInfo, err: anyerror) void {
    Caller.handleWebIDLBindingError(local, err, info);
}

fn arguments(adapter: *const Adapter, info: Caller.FunctionCallbackInfo) ![]binding.Value {
    const values = try adapter.local.call_arena.alloc(binding.Value, info.length());
    for (values, 0..) |*value, index| {
        value.* = adapter.toBindingValue(info.getArg(@intCast(index), adapter.local));
    }
    return values;
}

fn receiverValue(adapter: *const Adapter, info: Caller.FunctionCallbackInfo) binding.Value {
    return adapter.toBindingValue(.{ .local = adapter.local, .handle = @ptrCast(info.getThis()) });
}

pub fn constructor(comptime T: type, comptime make: anytype, comptime native: binding.NativeConstructor) Callback {
    return &struct {
        fn callback(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
            var caller: Caller = undefined;
            if (!caller.initFromHandle(handle)) return;
            defer caller.deinit();
            const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
            if (!info.isConstructCall()) return fail(&caller.local, info, error.TypeError);
            var adapter = Adapter.forInterface(T, &caller.local);
            var state = Construct{ .adapter = &adapter, .this_handle = info.getThis() };
            const host = adapter.host();
            const operation = make(&host, @ptrCast(&state), caller.local.call_arena, native);
            const values = arguments(&adapter, info) catch |err| return fail(&caller.local, info, err);
            const result = operation.invokeConstructor(values) catch |err| return fail(&caller.local, info, err);
            info.getReturnValue().set(adapter.fromBindingValue(result));
        }
    }.callback;
}

pub fn getter(comptime T: type, comptime make: anytype, comptime native: binding.NativeGetter) Callback {
    return &struct {
        fn callback(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
            var caller: Caller = undefined;
            if (!caller.initFromHandle(handle)) return;
            defer caller.deinit();
            const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
            var adapter = Adapter.forInterface(T, &caller.local);
            const instance = TaggedOpaque.fromJS(*T, info.getThis()) catch return fail(&caller.local, info, error.TypeError);
            var state = Instance(T){ .adapter = &adapter, .instance = instance };
            const host = adapter.host();
            const attribute = make(&host, @ptrCast(&state), caller.local.call_arena, native, null);
            const result = attribute.getAttribute(receiverValue(&adapter, info)) catch |err| return fail(&caller.local, info, err);
            info.getReturnValue().set(adapter.fromBindingValue(result));
        }
    }.callback;
}

pub fn setter(comptime T: type, comptime make: anytype, comptime get: binding.NativeGetter, comptime set: binding.NativeSetter) Callback {
    return &struct {
        fn callback(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
            var caller: Caller = undefined;
            if (!caller.initFromHandle(handle)) return;
            defer caller.deinit();
            const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
            var adapter = Adapter.forInterface(T, &caller.local);
            const instance = TaggedOpaque.fromJS(*T, info.getThis()) catch return fail(&caller.local, info, error.TypeError);
            var state = Instance(T){ .adapter = &adapter, .instance = instance };
            const host = adapter.host();
            const attribute = make(&host, @ptrCast(&state), caller.local.call_arena, get, set);
            const value = adapter.toBindingValue(info.getArg(0, &caller.local));
            attribute.setAttribute(receiverValue(&adapter, info), value) catch |err| return fail(&caller.local, info, err);
        }
    }.callback;
}

pub fn method(comptime T: type, comptime make: anytype, comptime native: binding.NativeMethod) Callback {
    return &struct {
        fn callback(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
            var caller: Caller = undefined;
            if (!caller.initFromHandle(handle)) return;
            defer caller.deinit();
            const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
            var adapter = Adapter.forInterface(T, &caller.local);
            const instance = TaggedOpaque.fromJS(*T, info.getThis()) catch return fail(&caller.local, info, error.TypeError);
            var state = Instance(T){ .adapter = &adapter, .instance = instance };
            const host = adapter.host();
            const operation = make(&host, @ptrCast(&state), caller.local.call_arena, native);
            const values = arguments(&adapter, info) catch |err| return fail(&caller.local, info, err);
            const result = operation.invokeMethod(receiverValue(&adapter, info), values) catch |err| return fail(&caller.local, info, err);
            info.getReturnValue().set(adapter.fromBindingValue(result));
        }
    }.callback;
}

pub fn staticMethod(comptime T: type, comptime make: anytype, comptime native: binding.NativeMethod) Callback {
    return &struct {
        fn callback(handle: ?*const v8.FunctionCallbackInfo) callconv(.c) void {
            var caller: Caller = undefined;
            if (!caller.initFromHandle(handle)) return;
            defer caller.deinit();
            const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
            var adapter = Adapter.forInterface(T, &caller.local);
            const host = adapter.host();
            const operation = make(&host, @ptrCast(&adapter), caller.local.call_arena, native);
            const values = arguments(&adapter, info) catch |err| return fail(&caller.local, info, err);
            const result = operation.invokeStaticMethod(values) catch |err| return fail(&caller.local, info, err);
            info.getReturnValue().set(adapter.fromBindingValue(result));
        }
    }.callback;
}
