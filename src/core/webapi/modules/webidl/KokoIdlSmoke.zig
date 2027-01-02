//! Runtime smoke surface for the generated koko-idl executable binding path.
//!
//! This intentionally small interface is registered last in ApiRegistry. It
//! exercises constructor, method, boolean attribute, borrowed handles, brand
//! checks and Core's normal V8 exception path without changing a production
//! Web API implementation.

const idl = @import("koko_idl");
const generated = @import("../../../js/webidl_native.zig").generated;
const js = @import("../../../js/js.zig");
const IdlHost = @import("../../../js/WebIDLHost.zig");

const KokoIdlSmoke = @This();

name: []const u16,
enabled: bool = false,

fn nativeConstruct(userdata: *anyopaque, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Construct = @ptrCast(@alignCast(userdata));
    if (arguments.len != 1 or arguments[0].kind != .dom_string) return error.TypeError;

    const name = switch (arguments[0].value) {
        .dom_string => |value| value,
        else => return error.TypeError,
    };
    const stored_name = state.adapter.local.ctx.arena.dupe(u16, name) catch return error.OutOfMemory;
    const instance = state.adapter.local.ctx.arena.create(KokoIdlSmoke) catch return error.OutOfMemory;
    instance.* = .{ .name = stored_name };

    return IdlHost.constructed(state, instance);
}

fn nativeAdd(userdata: *anyopaque, receiver: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Instance(KokoIdlSmoke) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(KokoIdlSmoke, receiver);
    if (arguments.len != 2 or arguments[0].kind != .long or arguments[1].kind != .long) return error.TypeError;
    return .{
        .kind = .long,
        .value = .{ .long = arguments[0].value.long +% arguments[1].value.long },
    };
}

fn nativeEchoBigInt(userdata: *anyopaque, receiver: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Instance(KokoIdlSmoke) = @ptrCast(@alignCast(userdata));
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
    const state: *IdlHost.Instance(KokoIdlSmoke) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(KokoIdlSmoke, receiver);
    return .{ .kind = .dom_string, .value = .{ .dom_string = state.instance.name } };
}

fn nativeGetEnabled(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Instance(KokoIdlSmoke) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(KokoIdlSmoke, receiver);
    return .{ .kind = .boolean, .value = .{ .boolean = state.instance.enabled } };
}

fn nativeSetEnabled(userdata: *anyopaque, receiver: idl.binding.Value, value: *const idl.binding.NativeValue) idl.binding.Error!void {
    const state: *IdlHost.Instance(KokoIdlSmoke) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(KokoIdlSmoke, receiver);
    if (value.kind != .boolean) return error.TypeError;
    state.instance.enabled = value.value.boolean;
}

fn nativeTypedArrayByteLength(userdata: *anyopaque, receiver: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Instance(KokoIdlSmoke) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(KokoIdlSmoke, receiver);
    if (arguments.len != 1) return error.TypeError;
    const length = switch (arguments[0].value) {
        .typed_array => |item| item.byte_length,
        else => return error.TypeError,
    };
    return .{ .kind = .long, .value = .{ .long = @intCast(length) } };
}

fn nativeBufferSourceByteLength(userdata: *anyopaque, receiver: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *IdlHost.Instance(KokoIdlSmoke) = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(KokoIdlSmoke, receiver);
    if (arguments.len != 1) return error.TypeError;
    const length = switch (arguments[0].value) {
        .buffer_source => |item| item.byte_length,
        else => return error.TypeError,
    };
    return .{ .kind = .long, .value = .{ .long = @intCast(length) } };
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(KokoIdlSmoke);
    pub const Meta = struct {
        pub const name = "KokoIdlSmoke";
        /// A binding-generator fixture, not a web platform interface.
        pub const skip_global = !@import("builtin").is_test;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = js.bridge.Constructor{ .arity = 1, .func = IdlHost.constructor(generated.KokoIdlSmoke.make_init, nativeConstruct) };
    pub const name = js.bridge.Accessor{ .getter = IdlHost.getter(KokoIdlSmoke, generated.KokoIdlSmoke.make_name, nativeGetName) };
    pub const enabled = js.bridge.Accessor{ .getter = IdlHost.getter(KokoIdlSmoke, generated.KokoIdlSmoke.make_enabled, nativeGetEnabled), .setter = IdlHost.setter(KokoIdlSmoke, generated.KokoIdlSmoke.make_enabled, nativeGetEnabled, nativeSetEnabled) };
    pub const add = js.bridge.Function{ .static = false, .arity = 2, .func = IdlHost.method(KokoIdlSmoke, generated.KokoIdlSmoke.make_add, nativeAdd) };
    pub const echoBigInt = js.bridge.Function{ .static = false, .arity = 1, .func = IdlHost.method(KokoIdlSmoke, generated.KokoIdlSmoke.make_echoBigInt, nativeEchoBigInt) };
    pub const typedArrayByteLength = js.bridge.Function{ .static = false, .arity = 1, .func = IdlHost.method(KokoIdlSmoke, generated.KokoIdlSmoke.make_typedArrayByteLength, nativeTypedArrayByteLength) };
    pub const bufferSourceByteLength = js.bridge.Function{ .static = false, .arity = 1, .func = IdlHost.method(KokoIdlSmoke, generated.KokoIdlSmoke.make_bufferSourceByteLength, nativeBufferSourceByteLength) };
};

const testing = @import("../../../../testing/testing.zig");

test "koko_idl_generated_binding: generated koko-idl binding executes through Core" {
    try testing.htmlRunner("regression/koko_idl_generated_binding.html", .{});
}
