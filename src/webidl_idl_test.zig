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

fn evalScript(isolate: *v8.Isolate, context: *const v8.Context, source: []const u8) !*const v8.Value {
    const script_name = v8.v8__String__NewFromUtf8(isolate, "webidl-idl-test", v8.kNormal, 15) orelse return error.StringCreationFailed;
    const script_source = v8.v8__String__NewFromUtf8(isolate, source.ptr, v8.kNormal, @intCast(source.len)) orelse return error.StringCreationFailed;
    var origin: v8.ScriptOrigin = undefined;
    v8.v8__ScriptOrigin__CONSTRUCT(&origin, script_name);
    var compiler_source: v8.ScriptCompilerSource = undefined;
    v8.v8__ScriptCompiler__Source__CONSTRUCT2(script_source, &origin, null, &compiler_source);
    defer v8.v8__ScriptCompiler__Source__DESTRUCT(&compiler_source);
    const script = v8.v8__ScriptCompiler__Compile(context, &compiler_source, v8.kNoCompileOptions, v8.kNoCacheNoReason) orelse return error.CompilationFailed;
    return v8.v8__Script__Run(script, context) orelse error.ExecutionFailed;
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

    // An abrupt element conversion owns the iterator until IteratorClose. The
    // close callback must run even when the conversion itself came from V8,
    // and the original exception remains the reported failure.
    const throwing_iterable = try evalScript(runtime.isolate, runtime.context,
        "({closed:false,[Symbol.iterator](){const owner=this;return {next(){return {value:Symbol('bad'),done:false}},return(){owner.closed=true;return {done:true}}}}})");
    var conversion_try_catch: v8.TryCatch = undefined;
    v8.v8__TryCatch__CONSTRUCT(&conversion_try_catch, runtime.isolate);
    defer v8.v8__TryCatch__DESTRUCT(&conversion_try_catch);
    try std.testing.expectError(error.JsException, descriptor_convert(host.userdata, value(throwing_iterable), &list_parameter));
    try std.testing.expect(v8.v8__TryCatch__HasCaught(&conversion_try_catch));
    const closed_key = v8.v8__String__NewFromUtf8(runtime.isolate, "closed", v8.kNormal, 6) orelse return error.StringCreationFailed;
    const closed = v8.v8__Object__Get(@ptrCast(throwing_iterable), runtime.context, @ptrCast(closed_key)) orelse return error.PropertyReadFailed;
    try std.testing.expect(v8.v8__Value__BooleanValue(closed, runtime.isolate));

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
