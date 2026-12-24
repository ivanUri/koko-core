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

fn brandedAsBlob(context: *const anyopaque, candidate: binding.Value, name: []const u8) bool {
    _ = context;
    _ = candidate;
    return std.mem.eql(u8, name, "Blob");
}

// One isolate per process: V8 cannot be re-initialized after disposal, so the
// composite cases live in a single test.
test "production WebIDL adapter composite conversions" {
    var runtime = try TestRuntime.init();
    defer runtime.deinit();
    var call_arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer call_arena.deinit();

    var adapter = WebIDLAdapter.Adapter{
        .runtime = .{ .isolate = runtime.isolate, .context = runtime.context, .allocator = call_arena.allocator() },
        .interfaces = .{ .context = @ptrCast(&runtime), .isBranded = brandedAsBlob },
    };
    const host = adapter.host();
    const from_literal = host.convertDefaultDescriptor.?;
    const descriptor_convert = host.convertDescriptor.?;

    // Dictionary: present member, defaulted member and reverse conversion.
    const dictionary_parameter = binding.Parameter{
        .name = "options",
        .kind = .dictionary,
        .type_descriptor = .{ .kind = .dictionary, .fields = &.{
            .{ .name = "fatal", .type_descriptor = .{ .kind = .boolean }, .default_value = "false" },
            .{ .name = "size", .type_descriptor = .{ .kind = .long }, .default_value = "0x10" },
        } },
    };
    const source = (try from_literal(host.userdata, "{\"fatal\":true}", &.{ .name = "", .kind = .any })).value.any_value;
    const dictionary = try descriptor_convert(host.userdata, source, &dictionary_parameter);
    try std.testing.expect(dictionary.value.dictionary.fields[0].value.value.boolean);
    try std.testing.expectEqual(@as(i32, 16), dictionary.value.dictionary.fields[1].value.value.long);

    const reflected = try host.toJs(host.userdata, &dictionary);
    const reread = try descriptor_convert(host.userdata, reflected, &dictionary_parameter);
    try std.testing.expectEqual(@as(i32, 16), reread.value.dictionary.fields[1].value.value.long);

    // [LegacyNullToEmptyString].
    const null_value = value(@ptrCast(v8.v8__Null(runtime.isolate).?));
    const empty = try descriptor_convert(host.userdata, null_value, &.{
        .name = "",
        .kind = .dom_string,
        .string_policy = .legacy_null_to_empty,
    });
    try std.testing.expectEqual(@as(usize, 0), empty.value.dom_string.len);

    // BigInt round trip.
    var words = [_]u64{ 7, 1 };
    const big = binding.NativeValue{ .kind = .bigint, .value = .{ .bigint = .{ .negative = true, .limbs = &words, .allocator = std.testing.allocator } } };
    var back = try host.convert(host.userdata, try host.toJs(host.userdata, &big), .bigint);
    defer binding.releaseNativeValue(host.userdata, &back);
    try std.testing.expect(back.value.bigint.negative);
    try std.testing.expectEqualSlices(u64, &words, back.value.bigint.limbs);

    // Interface brand is delegated to the host policy.
    const blob_parameter = binding.Parameter{ .name = "", .kind = .interface, .type_descriptor = .{ .kind = .interface, .name = "Blob" } };
    const branded = try descriptor_convert(host.userdata, source, &blob_parameter);
    try std.testing.expectEqual(binding.ConversionKind.interface, branded.kind);
    const file_parameter = binding.Parameter{ .name = "", .kind = .interface, .type_descriptor = .{ .kind = .interface, .name = "File" } };
    try std.testing.expectError(error.TypeError, descriptor_convert(host.userdata, source, &file_parameter));

    try std.testing.expectError(error.TypeError, host.convert(host.userdata, source, .callback_function));

    // Sequence, record, union and enumeration, in both directions.
    const long_type = binding.TypeDescriptor{ .kind = .long };
    const text_type = binding.TypeDescriptor{ .kind = .dom_string };
    const list_type = binding.TypeDescriptor{ .kind = .sequence, .arguments = &.{long_type} };
    const list_parameter = binding.Parameter{ .name = "", .kind = .sequence, .type_descriptor = list_type };
    const array = (try from_literal(host.userdata, "[1,2,3]", &.{ .name = "", .kind = .any })).value.any_value;
    const list = try descriptor_convert(host.userdata, array, &list_parameter);
    try std.testing.expectEqual(@as(usize, 3), list.value.sequence.elements.len);
    try std.testing.expectEqual(@as(i32, 3), list.value.sequence.elements[2].value.long);
    const list_again = try descriptor_convert(host.userdata, try host.toJsTypeDescriptor.?(host.userdata, &list, &list_type), &list_parameter);
    try std.testing.expectEqual(@as(usize, 3), list_again.value.sequence.elements.len);

    const map_parameter = binding.Parameter{ .name = "", .kind = .record, .type_descriptor = .{ .kind = .record, .arguments = &.{ text_type, long_type } } };
    const map = try descriptor_convert(host.userdata, source, &map_parameter);
    try std.testing.expectEqual(@as(usize, 1), map.value.record.entries.len);
    try std.testing.expectEqual(@as(i32, 1), map.value.record.entries[0].value.value.long);

    const choice_type = binding.TypeDescriptor{ .kind = .union_type, .arguments = &.{ list_type, text_type } };
    const choice_parameter = binding.Parameter{ .name = "", .kind = .union_type, .type_descriptor = choice_type };
    const chose_list = try descriptor_convert(host.userdata, array, &choice_parameter);
    try std.testing.expectEqual(@as(usize, 0), chose_list.value.union_type.branch);
    const chose_text = try descriptor_convert(host.userdata, number_from_literal: {
        break :number_from_literal (try from_literal(host.userdata, "7", &.{ .name = "", .kind = .any })).value.any_value;
    }, &choice_parameter);
    try std.testing.expectEqual(@as(usize, 1), chose_text.value.union_type.branch);

    const mode_type = binding.TypeDescriptor{ .kind = .enumeration, .values = &.{ "slow", "fast" } };
    const mode_parameter = binding.Parameter{ .name = "", .kind = .enumeration, .type_descriptor = mode_type };
    const fast = (try from_literal(host.userdata, "\"fast\"", &.{ .name = "", .kind = .any })).value.any_value;
    const mode = try descriptor_convert(host.userdata, fast, &mode_parameter);
    try std.testing.expectEqual(@as(usize, 1), mode.value.enumeration);
    _ = try host.toJsTypeDescriptor.?(host.userdata, &mode, &mode_type);
    try std.testing.expectError(error.TypeError, descriptor_convert(host.userdata, array, &mode_parameter));
}
