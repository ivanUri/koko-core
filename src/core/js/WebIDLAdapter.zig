//! Core facade over the V8 binding host: it supplies the current realm and the
//! brand policy. All conversion lives in WebIDLRuntimeAdapter, which the
//! standalone `test-idl` artifact exercises directly.
const std = @import("std");
const idl = @import("koko_idl");
const js = @import("js.zig");
const Leaf = @import("WebIDLRuntimeAdapter.zig");
const binding = idl.binding;
const Adapter = @This();

local: *const js.Local,
receiver_name: []const u8 = "",
brand: ?*const fn (*const Adapter, binding.Value) bool = null,
/// Initialized by `host()`; the adapter must not move afterwards.
leaf: Leaf.Adapter = undefined,

/// Generated receiver checks never use global constructors or JS instanceof.
pub fn forInterface(comptime T: type, local: *const js.Local) Adapter {
    return .{
        .local = local,
        .receiver_name = js.bridge.Struct(T).JsApi.Meta.name,
        .brand = &struct {
            fn check(self: *const Adapter, value: binding.Value) bool {
                return self.fromBindingValue(value).isBranded(T);
            }
        }.check,
    };
}

pub fn host(self: *Adapter) binding.Host {
    self.leaf = self.runtimeAdapter();
    return self.leaf.host();
}

fn runtimeAdapter(self: *const Adapter) Leaf.Adapter {
    return .{
        .runtime = .{
            .isolate = self.local.isolate.handle,
            .context = self.local.handle,
            .allocator = self.local.call_arena,
            .bigint_allocator = self.local.ctx.env.allocator,
        },
        .interfaces = .{ .context = @ptrCast(self), .isBranded = isBrandedName },
    };
}

fn isBrandedName(context: *const anyopaque, value: binding.Value, name: []const u8) bool {
    const self: *const Adapter = @ptrCast(@alignCast(context));
    return self.fromBindingValue(value).isBrandedName(name);
}

pub fn toBindingValue(_: *const Adapter, value: js.Value) binding.Value {
    return .{ .handle = @constCast(@as(*const anyopaque, @ptrCast(value.handle))) };
}

pub fn fromBindingValue(self: *const Adapter, value: binding.Value) js.Value {
    return .{ .local = self.local, .handle = @ptrCast(value.handle) };
}

pub fn requireBrand(self: *const Adapter, comptime T: type, value: binding.Value) binding.Error!void {
    if (!self.fromBindingValue(value).isBranded(T)) return error.TypeError;
}

pub const conversionFailure = Leaf.failure;

/// No user code may run between converting the destination and consuming it.
pub fn uint8Array(self: *const Adapter, value: js.Value) binding.Error!binding.NativeValue {
    return self.runtimeAdapter().uint8Array(self.toBindingValue(value));
}

pub fn writeTypedArrayBytes(self: *const Adapter, typed: *const binding.TypedArrayValue) binding.Error!void {
    return self.runtimeAdapter().writeTypedArrayBytes(typed);
}

test "adapter exposes the call-scoped binding contract" {
    comptime {
        _ = Adapter.host;
        _ = Adapter.requireBrand;
    }
}
