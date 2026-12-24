//! Focused V8-backed tests for the production WebIDL Runtime Adapter.
//!
//! This root deliberately imports no Core facade. It creates only the V8
//! platform/isolate/context needed to exercise WebIDLAdapter's binding host.

const std = @import("std");
const v8 = @import("v8").c;
const idl = @import("koko_idl");
const binding = idl.binding;
const WebIDLAdapter = @import("core/js/WebIDLRuntimeAdapter.zig");
const _v8_inspector_stubs = @import("core/js/WebIDLV8Stubs.zig");

comptime {
    _ = _v8_inspector_stubs;
}

const TestRuntime = struct {
    platform: *v8.Platform,
    isolate: *v8.Isolate,
    context: *const v8.Context,
    handle_scope: v8.HandleScope,
    array_buffer_allocator: *v8.ArrayBufferAllocator,

    fn init() !TestRuntime {
        if (v8.v8__V8__InitializeICU() == false) return error.FailedToInitializeICU;
        const platform = v8.v8__Platform__NewDefaultPlatform(0, 1) orelse return error.PlatformCreationFailed;
        v8.v8__V8__InitializePlatform(platform);
        v8.v8__V8__Initialize();
        errdefer {
            _ = v8.v8__V8__Dispose();
            v8.v8__V8__DisposePlatform();
            v8.v8__Platform__DELETE(platform);
        }

        var params: v8.CreateParams = undefined;
        v8.v8__Isolate__CreateParams__CONSTRUCT(&params);
        params.array_buffer_allocator = v8.v8__ArrayBuffer__Allocator__NewDefaultAllocator();
        errdefer v8.v8__ArrayBuffer__Allocator__DELETE(params.array_buffer_allocator.?);

        const isolate = v8.v8__Isolate__New(&params) orelse return error.IsolateCreationFailed;
        errdefer v8.v8__Isolate__Dispose(isolate);
        v8.v8__Isolate__Enter(isolate);
        errdefer v8.v8__Isolate__Exit(isolate);

        var handle_scope: v8.HandleScope = undefined;
        v8.v8__HandleScope__CONSTRUCT(&handle_scope, isolate);
        errdefer v8.v8__HandleScope__DESTRUCT(&handle_scope);

        const context = v8.v8__Context__New(isolate, null, null) orelse return error.ContextCreationFailed;
        v8.v8__Context__Enter(context);

        return .{
            .platform = platform,
            .isolate = isolate,
            .context = context,
            .handle_scope = handle_scope,
            .array_buffer_allocator = params.array_buffer_allocator.?,
        };
    }

    fn deinit(self: *TestRuntime) void {
        v8.v8__Context__Exit(self.context);
        v8.v8__HandleScope__DESTRUCT(&self.handle_scope);
        v8.v8__Isolate__Exit(self.isolate);
        v8.v8__Isolate__Dispose(self.isolate);
        v8.v8__ArrayBuffer__Allocator__DELETE(self.array_buffer_allocator);
        _ = v8.v8__V8__Dispose();
        v8.v8__V8__DisposePlatform();
        v8.v8__Platform__DELETE(self.platform);
    }
};

fn value(handle: *const v8.Value) binding.Value {
    return .{ .handle = @constCast(@as(*const anyopaque, @ptrCast(handle))) };
}

test "production WebIDL adapter converts real V8 values without Core boot" {
    var runtime = try TestRuntime.init();
    defer runtime.deinit();
    var call_arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer call_arena.deinit();

    var adapter = WebIDLAdapter.Adapter{ .runtime = .{ .isolate = runtime.isolate, .context = runtime.context, .allocator = call_arena.allocator() } };
    const host = adapter.host();

    const undefined_value = value(v8.v8__Undefined(runtime.isolate).?);
    const number_value = value(@ptrCast(v8.v8__Number__New(runtime.isolate, 42.75)));
    const string_value = value(@ptrCast(v8.v8__String__NewFromUtf8(runtime.isolate, "hello", v8.kNormal, 5)));

    try std.testing.expectEqual(binding.ValueKind.undefined, try host.typeOf(host.userdata, undefined_value));
    try std.testing.expectEqual(binding.ValueKind.number, try host.typeOf(host.userdata, number_value));
    try std.testing.expectEqual(binding.ValueKind.string, try host.typeOf(host.userdata, string_value));

    const integer = try host.convert(host.userdata, number_value, .long);
    try std.testing.expectEqual(@as(i32, 42), integer.value.long);

    const text = try host.convert(host.userdata, string_value, .dom_string);
    try std.testing.expectEqualSlices(u16, &[_]u16{ 'h', 'e', 'l', 'l', 'o' }, text.value.dom_string);

    const round_trip = try host.toJs(host.userdata, &integer);
    var maybe: v8.MaybeI32 = undefined;
    v8.v8__Value__Int32Value(@ptrCast(round_trip.handle), runtime.context, &maybe);
    try std.testing.expect(maybe.has_value);
    try std.testing.expectEqual(@as(i32, 42), maybe.value);

    const array_buffer = v8.v8__ArrayBuffer__New(runtime.isolate, 3) orelse return error.ArrayBufferCreationFailed;
    const uint8_array = v8.v8__Uint8Array__New(array_buffer, 0, 3) orelse return error.TypedArrayCreationFailed;
    const typed = try host.convert(host.userdata, value(@ptrCast(uint8_array)), .uint8_array);
    try std.testing.expectEqual(binding.ConversionKind.uint8_array, typed.kind);
    try std.testing.expectEqual(@as(usize, 3), typed.value.typed_array.byte_length);
}
