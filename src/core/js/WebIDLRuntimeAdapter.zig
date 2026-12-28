//! Leaf V8 capability used by the production WebIDL binding host.
//!
//! This module intentionally depends only on V8 and koko-idl. The browser
//! facade (WebIDLAdapter) supplies a realm's isolate/context and plugs its
//! object branding policy in through `InterfaceCheck`. This is the only V8
//! conversion implementation behind the binding host, so the standalone tests
//! exercise the same code as production without importing DOM, Page,
//! networking, or the application umbrella.
//!
//! Unsupported descriptor kinds fail explicitly; no engine handle is retained.

const std = @import("std");
const v8 = @import("v8").c;
const idl = @import("koko_idl");
const binding = idl.binding;

pub const Runtime = struct {
    isolate: *v8.Isolate,
    context: *const v8.Context,
    /// Call-scoped: converted strings, byte snapshots and dictionary fields.
    allocator: std.mem.Allocator,
    /// BigInt limbs are released through `binding.releaseNativeValue`, so they
    /// can live on a longer-lived allocator than the call arena.
    bigint_allocator: ?std.mem.Allocator = null,
};

/// Host-owned brand predicate. It must not run user code.
pub const InterfaceCheck = struct {
    context: *const anyopaque,
    isBranded: *const fn (context: *const anyopaque, value: binding.Value, name: []const u8) bool,
};

pub const Adapter = struct {
    runtime: Runtime,
    interfaces: ?InterfaceCheck = null,
    last_error: ?binding.Error = null,

    pub fn host(self: *Adapter) binding.Host {
        return .{
            .userdata = @ptrCast(self),
            .typeOf = typeOf,
            .convert = convert,
            .convertDescriptor = convertDescriptor,
            .convertDefaultDescriptor = convertDefaultDescriptor,
            .toJs = toJs,
            .toJsTypeDescriptor = toJsTypeDescriptor,
            .isInstanceOf = if (self.interfaces != null) isInstanceOf else null,
            .isUint8Array = isUint8Array,
            .undefinedValue = undefinedValue,
            .reportError = reportError,
        };
    }

    /// No user code may run between converting the destination and consuming it.
    pub fn uint8Array(self: *const Adapter, value: binding.Value) binding.Error!binding.NativeValue {
        return typedArrayValue(self, value, .uint8_array, .{});
    }

    /// Commit bytes produced by a native output operation back to the rooted JS
    /// view. Input conversion remains snapshot-based, while writable WebIDL
    /// parameters use this explicit commit point so ownership is never implicit.
    pub fn writeTypedArrayBytes(self: *const Adapter, typed: *const binding.TypedArrayValue) binding.Error!void {
        const value = rawValue(typed.value);
        if (!v8.v8__Value__IsTypedArray(value)) return error.TypeError;
        const view: *const v8.ArrayBufferView = @ptrCast(value);
        const buffer = v8.v8__ArrayBufferView__GetBuffer(view) orelse return error.TypeError;
        if (v8.v8__ArrayBufferBase__WasDetached(buffer)) return error.TypeError;
        const offset = v8.v8__ArrayBufferView__ByteOffset(view);
        const len = v8.v8__ArrayBufferView__ByteLength(view);
        if (offset != typed.byte_offset or len != typed.byte_length or typed.bytes.len != len) return error.TypeError;
        var backing = v8.v8__ArrayBufferBase__GetBackingStore(buffer);
        defer v8.std__shared_ptr__v8__BackingStore__reset(&backing);
        const store = v8.std__shared_ptr__v8__BackingStore__get(&backing) orelse return error.TypeError;
        const capacity = v8.v8__BackingStore__ByteLength(store);
        if (offset > capacity or len > capacity - offset) return error.TypeError;
        if (len == 0) return;
        const data = v8.v8__BackingStore__Data(store) orelse return error.TypeError;
        @memcpy((@as([*]u8, @ptrCast(data)) + offset)[0..len], typed.bytes);
        _ = self;
    }
};

fn fromUserdata(userdata: *anyopaque) *Adapter {
    return @ptrCast(@alignCast(userdata));
}

fn rawValue(value: binding.Value) *const v8.Value {
    return @ptrCast(value.handle);
}

fn bindingValue(value: *const v8.Value) binding.Value {
    return .{ .handle = @constCast(@as(*const anyopaque, @ptrCast(value))) };
}

pub fn failure(err: anyerror) binding.Error {
    return switch (err) {
        error.TypeError => error.TypeError,
        error.RangeError => error.RangeError,
        error.OutOfMemory => error.OutOfMemory,
        error.JsException => error.JsException,
        else => error.Exception,
    };
}

fn typeOf(userdata: *anyopaque, value: binding.Value) binding.Error!binding.ValueKind {
    _ = userdata;
    const raw = rawValue(value);
    if (v8.v8__Value__IsUndefined(raw)) return .undefined;
    if (v8.v8__Value__IsNull(raw)) return .null;
    if (v8.v8__Value__IsFunction(raw)) return .function;
    if (v8.v8__Value__IsObject(raw)) return .object;
    if (v8.v8__Value__IsBoolean(raw)) return .boolean;
    if (v8.v8__Value__IsNumber(raw)) return .number;
    if (v8.v8__Value__IsBigInt(raw)) return .bigint;
    if (v8.v8__Value__IsSymbol(raw)) return .symbol;
    if (v8.v8__Value__IsString(raw)) return .string;
    return error.Unsupported;
}

fn strictString(self: *const Adapter, value: *const v8.Value) binding.Error!*const v8.String {
    if (v8.v8__Value__IsString(value)) return @ptrCast(value);
    if (v8.v8__Value__IsSymbol(value)) return error.TypeError;
    return v8.v8__Value__ToString(value, self.runtime.context) orelse error.JsException;
}

fn readUtf16(self: *const Adapter, value: *const v8.Value) binding.Error![]u16 {
    const string = try strictString(self, value);
    const len: usize = @intCast(v8.v8__String__Length(string));
    const units = self.runtime.allocator.alloc(u16, len) catch |err| return failure(err);
    if (len != 0) v8.v8__String__WriteUtf16(string, self.runtime.isolate, 0, @intCast(len), units.ptr);
    return units;
}

fn numberValue(self: *const Adapter, value: *const v8.Value) binding.Error!f64 {
    var maybe: v8.MaybeF64 = undefined;
    v8.v8__Value__NumberValue(value, self.runtime.context, &maybe);
    if (!maybe.has_value) return error.JsException;
    return maybe.value;
}

fn numeric(policy: binding.NumericPolicy) idl.conversion.Mode {
    return switch (policy) {
        .modulo => .modulo,
        .clamp => .clamp,
        .enforce_range => .enforce_range,
    };
}

fn numericValue(self: *const Adapter, value: *const v8.Value, kind: binding.ConversionKind, policy: binding.NumericPolicy) binding.Error!binding.NativeValue {
    const number = try numberValue(self, value);
    const mode = numeric(policy);
    return switch (kind) {
        .byte => .{ .kind = kind, .value = .{ .byte = idl.conversion.integer(i8, number, mode) catch |err| return failure(err) } },
        .octet => .{ .kind = kind, .value = .{ .octet = idl.conversion.integer(u8, number, mode) catch |err| return failure(err) } },
        .short => .{ .kind = kind, .value = .{ .short = idl.conversion.integer(i16, number, mode) catch |err| return failure(err) } },
        .unsigned_short => .{ .kind = kind, .value = .{ .unsigned_short = idl.conversion.integer(u16, number, mode) catch |err| return failure(err) } },
        .long => .{ .kind = kind, .value = .{ .long = idl.conversion.integer(i32, number, mode) catch |err| return failure(err) } },
        .unsigned_long => .{ .kind = kind, .value = .{ .unsigned_long = idl.conversion.integer(u32, number, mode) catch |err| return failure(err) } },
        .long_long => .{ .kind = kind, .value = .{ .long_long = idl.conversion.integer(i64, number, mode) catch |err| return failure(err) } },
        .unsigned_long_long => .{ .kind = kind, .value = .{ .unsigned_long_long = idl.conversion.integer(u64, number, mode) catch |err| return failure(err) } },
        .float => .{ .kind = kind, .value = .{ .float = idl.conversion.floating(f32, number, true) catch |err| return failure(err) } },
        .unrestricted_float => .{ .kind = kind, .value = .{ .unrestricted_float = idl.conversion.floating(f32, number, false) catch |err| return failure(err) } },
        .double => .{ .kind = kind, .value = .{ .double = idl.conversion.floating(f64, number, true) catch |err| return failure(err) } },
        .unrestricted_double => .{ .kind = kind, .value = .{ .unrestricted_double = idl.conversion.floating(f64, number, false) catch |err| return failure(err) } },
        else => error.Unsupported,
    };
}

fn typedKind(value: *const v8.Value) ?binding.TypedArrayKind {
    if (v8.v8__Value__IsInt8Array(value)) return .int8;
    if (v8.v8__Value__IsUint8Array(value)) return .uint8;
    if (v8.v8__Value__IsUint8ClampedArray(value)) return .uint8_clamped;
    if (v8.v8__Value__IsInt16Array(value)) return .int16;
    if (v8.v8__Value__IsUint16Array(value)) return .uint16;
    if (v8.v8__Value__IsInt32Array(value)) return .int32;
    if (v8.v8__Value__IsUint32Array(value)) return .uint32;
    if (v8.v8__Value__IsFloat16Array(value)) return .float16;
    if (v8.v8__Value__IsFloat32Array(value)) return .float32;
    if (v8.v8__Value__IsFloat64Array(value)) return .float64;
    if (v8.v8__Value__IsBigInt64Array(value)) return .bigint64;
    if (v8.v8__Value__IsBigUint64Array(value)) return .biguint64;
    return null;
}

fn expectedTypedKind(kind: binding.ConversionKind) ?binding.TypedArrayKind {
    return switch (kind) {
        .int8_array => .int8,
        .uint8_array => .uint8,
        .uint8_clamped_array => .uint8_clamped,
        .int16_array => .int16,
        .uint16_array => .uint16,
        .int32_array => .int32,
        .uint32_array => .uint32,
        .float16_array => .float16,
        .float32_array => .float32,
        .float64_array => .float64,
        .bigint64_array => .bigint64,
        .biguint64_array => .biguint64,
        else => null,
    };
}

fn elementSize(kind: binding.TypedArrayKind) usize {
    return switch (kind) {
        .int8, .uint8, .uint8_clamped => 1,
        .int16, .uint16, .float16 => 2,
        .int32, .uint32, .float32 => 4,
        .float64, .bigint64, .biguint64 => 8,
    };
}

fn typedArrayValue(self: *const Adapter, value: binding.Value, expected: binding.ConversionKind, policy: binding.BufferSourcePolicy) binding.Error!binding.NativeValue {
    const raw = rawValue(value);
    const actual = typedKind(raw) orelse return error.TypeError;
    if (expectedTypedKind(expected) != actual) return error.TypeError;
    const view: *const v8.ArrayBufferView = @ptrCast(raw);
    const buffer = v8.v8__ArrayBufferView__GetBuffer(view) orelse return error.TypeError;
    const offset = v8.v8__ArrayBufferView__ByteOffset(view);
    const len = v8.v8__ArrayBufferView__ByteLength(view);
    const detached = v8.v8__ArrayBufferBase__WasDetached(buffer);
    if (detached) return error.TypeError;
    const shared = v8.v8__ArrayBufferBase__IsShared(buffer);
    const resizable = v8.v8__ArrayBufferBase__IsResizableByUserJavaScript(buffer);
    if (shared and !policy.allow_shared) return error.TypeError;
    if (resizable and !policy.allow_resizable) return error.TypeError;
    var backing = v8.v8__ArrayBufferBase__GetBackingStore(buffer);
    defer v8.std__shared_ptr__v8__BackingStore__reset(&backing);
    const store = v8.std__shared_ptr__v8__BackingStore__get(&backing) orelse return error.TypeError;
    const capacity = v8.v8__BackingStore__ByteLength(store);
    if (offset > capacity or len > capacity - offset) return error.TypeError;
    const bytes = if (len == 0) &[_]u8{} else blk: {
        const data = v8.v8__BackingStore__Data(store) orelse return error.TypeError;
        const copy = self.runtime.allocator.alloc(u8, len) catch |err| return failure(err);
        @memcpy(copy, (@as([*]const u8, @ptrCast(data)) + offset)[0..len]);
        break :blk copy;
    };
    return .{ .kind = expected, .lifetime = .context_bound, .value = .{ .typed_array = .{
        .kind = actual,
        .value = value,
        .bytes = bytes,
        .byte_offset = offset,
        .byte_length = len,
        .element_size = elementSize(actual),
        .shared = shared,
        .resizable = resizable,
        .detached = detached,
    } } };
}

fn bufferSourceValue(self: *const Adapter, value: binding.Value, expected: binding.ConversionKind, policy: binding.BufferSourcePolicy) binding.Error!binding.NativeValue {
    const raw = rawValue(value);
    var buffer: *const v8.ArrayBufferBase = undefined;
    var offset: usize = 0;
    var len: usize = 0;
    var kind: binding.BufferSourceKind = undefined;
    if (v8.v8__Value__IsArrayBufferView(raw)) {
        const view: *const v8.ArrayBufferView = @ptrCast(raw);
        buffer = v8.v8__ArrayBufferView__GetBuffer(view) orelse return error.TypeError;
        offset = v8.v8__ArrayBufferView__ByteOffset(view);
        len = v8.v8__ArrayBufferView__ByteLength(view);
        kind = if (typedKind(raw) != null) .array_buffer_view else .data_view;
    } else if (v8.v8__Value__IsArrayBuffer(raw)) {
        buffer = @ptrCast(raw);
        len = v8.v8__ArrayBufferBase__ByteLength(buffer);
        kind = .array_buffer;
    } else if (v8.v8__Value__IsSharedArrayBuffer(raw)) {
        buffer = @ptrCast(raw);
        len = v8.v8__ArrayBufferBase__ByteLength(buffer);
        kind = .shared_array_buffer;
    } else return error.TypeError;
    if (v8.v8__ArrayBufferBase__WasDetached(buffer)) return error.TypeError;
    const shared = v8.v8__ArrayBufferBase__IsShared(buffer);
    const resizable = v8.v8__ArrayBufferBase__IsResizableByUserJavaScript(buffer);
    if (shared and !policy.allow_shared) return error.TypeError;
    if (resizable and !policy.allow_resizable) return error.TypeError;
    const expected_kind: binding.BufferSourceKind = switch (expected) {
        .array_buffer => .array_buffer,
        .shared_array_buffer => .shared_array_buffer,
        .data_view => .data_view,
        .array_buffer_view => .array_buffer_view,
        .buffer_source => kind,
        else => return error.Unsupported,
    };
    if (expected != .buffer_source and expected_kind != kind) return error.TypeError;
    var backing = v8.v8__ArrayBufferBase__GetBackingStore(buffer);
    defer v8.std__shared_ptr__v8__BackingStore__reset(&backing);
    const store = v8.std__shared_ptr__v8__BackingStore__get(&backing) orelse return error.TypeError;
    const capacity = v8.v8__BackingStore__ByteLength(store);
    if (offset > capacity or len > capacity - offset) return error.TypeError;
    const bytes = if (len == 0) &[_]u8{} else blk: {
        const data = v8.v8__BackingStore__Data(store) orelse return error.TypeError;
        const copy = self.runtime.allocator.alloc(u8, len) catch |err| return failure(err);
        @memcpy(copy, (@as([*]const u8, @ptrCast(data)) + offset)[0..len]);
        break :blk copy;
    };
    return .{ .kind = expected, .lifetime = .context_bound, .value = .{ .buffer_source = .{
        .kind = kind,
        .value = value,
        .bytes = bytes,
        .byte_offset = offset,
        .byte_length = len,
        .shared = shared,
        .resizable = resizable,
        .detached = false,
    } } };
}

fn bigintValue(self: *const Adapter, value: *const v8.Value) binding.Error!binding.NativeValue {
    if (!v8.v8__Value__IsBigInt(value)) return error.TypeError;
    const bigint: *const v8.BigInt = @ptrCast(value);
    const word_count_raw = v8.v8__BigInt__WordCount(bigint);
    if (word_count_raw < 0) return error.Exception;
    const word_count: usize = @intCast(word_count_raw);
    const allocator = self.runtime.bigint_allocator orelse self.runtime.allocator;
    const limbs = allocator.alloc(u64, word_count) catch |err| return failure(err);
    errdefer allocator.free(limbs);

    var sign_bit: c_int = 0;
    var capacity: c_int = word_count_raw;
    v8.v8__BigInt__ToWordsArray(bigint, &sign_bit, &capacity, limbs.ptr);
    if (capacity != word_count_raw) return error.Exception;
    return .{ .kind = .bigint, .value = .{ .bigint = .{
        .negative = sign_bit != 0 and word_count != 0,
        .limbs = limbs,
        .allocator = allocator,
    } } };
}

fn bigintHandle(self: *const Adapter, value: binding.BigInt) binding.Error!*const v8.Value {
    if (value.limbs.len > std.math.maxInt(c_int)) return error.RangeError;
    return @ptrCast(v8.v8__BigInt__NewFromWords(
        self.runtime.context,
        @intFromBool(value.negative and value.limbs.len != 0),
        @intCast(value.limbs.len),
        value.limbs.ptr,
    ) orelse return error.TypeError);
}

fn utf8Handle(self: *const Adapter, bytes: []const u8) binding.Error!*const v8.String {
    const empty = [_]u8{0};
    const ptr = if (bytes.len == 0) empty[0..].ptr else bytes.ptr;
    return v8.v8__String__NewFromUtf8(self.runtime.isolate, ptr, v8.kNormal, @intCast(bytes.len)) orelse error.TypeError;
}

fn isInstanceOf(userdata: *anyopaque, value: binding.Value, descriptor: *const binding.TypeDescriptor) binding.Error!bool {
    const self = fromUserdata(userdata);
    const interfaces = self.interfaces orelse return error.Unsupported;
    if (descriptor.name.len == 0) return error.Unsupported;
    return interfaces.isBranded(interfaces.context, value, descriptor.name);
}

fn dictionaryValue(userdata: *anyopaque, value: binding.Value, parameter: *const binding.Parameter) binding.Error!binding.NativeValue {
    const self = fromUserdata(userdata);
    const raw = rawValue(value);
    // Without a dictionary object there is nothing to read; a stand-in `{}`
    // would expose members of Object.prototype.
    const object: ?*const v8.Object = if (v8.v8__Value__IsUndefined(raw) or v8.v8__Value__IsNull(raw))
        null
    else if (v8.v8__Value__IsObject(raw))
        @ptrCast(raw)
    else
        return error.TypeError;
    const context = self.runtime.context;
    const fields = self.runtime.allocator.alloc(binding.DictionaryField, parameter.type_descriptor.fields.len) catch |err| return failure(err);
    for (fields) |*field| {
        field.* = .{
            .name = "",
            .value = .{ .kind = .null, .value = .null },
            .present = false,
        };
    }
    errdefer {
        for (fields) |*field| binding.releaseNativeValue(userdata, &field.value);
        self.runtime.allocator.free(fields);
    }
    for (fields, parameter.type_descriptor.fields) |*out, descriptor| {
        out.* = .{ .name = descriptor.name, .value = .{ .kind = descriptor.type_descriptor.kind, .value = .null }, .present = false };
        // One Get per member and no HasProperty; undefined means absent.
        var property: ?*const v8.Value = null;
        if (object) |source| {
            const key = try utf8Handle(self, descriptor.name);
            const found = v8.v8__Object__Get(source, context, @ptrCast(key)) orelse return error.JsException;
            if (!v8.v8__Value__IsUndefined(found)) property = found;
        }
        const field_parameter = binding.Parameter{
            .name = descriptor.name,
            .kind = descriptor.type_descriptor.kind,
            .nullable = descriptor.type_descriptor.nullable,
            .default_value = descriptor.default_value,
            .numeric_policy = descriptor.type_descriptor.numeric_policy,
            .string_policy = descriptor.type_descriptor.string_policy,
            .buffer_policy = descriptor.type_descriptor.buffer_policy,
            .type_descriptor = descriptor.type_descriptor,
        };
        if (property) |item| {
            out.value = try convertDescriptor(userdata, bindingValue(item), &field_parameter);
            out.present = true;
        } else if (descriptor.default_value) |literal| {
            out.value = try convertDefaultDescriptor(userdata, literal, &field_parameter);
            out.present = true;
        } else if (descriptor.required) {
            return error.TypeError;
        }
    }
    return .{ .kind = .dictionary, .value = .{ .dictionary = .{ .fields = fields, .allocator = self.runtime.allocator } } };
}

/// Upper bound on one converted iterable, so an endless iterator fails
/// instead of exhausting memory.
const max_sequence_length = 1 << 24;

fn elementParameter(descriptor: binding.TypeDescriptor) binding.Parameter {
    return .{
        .name = "",
        .kind = descriptor.kind,
        .nullable = descriptor.nullable,
        .numeric_policy = descriptor.numeric_policy,
        .string_policy = descriptor.string_policy,
        .buffer_policy = descriptor.buffer_policy,
        .type_descriptor = descriptor,
    };
}

fn convertNested(userdata: *anyopaque, value: *const v8.Value, descriptor: binding.TypeDescriptor) binding.Error!binding.NativeValue {
    return convertDescriptor(userdata, bindingValue(value), &elementParameter(descriptor));
}

fn getProperty(self: *const Adapter, object: *const v8.Value, key: *const v8.Value) binding.Error!*const v8.Value {
    return v8.v8__Object__Get(@ptrCast(object), self.runtime.context, key) orelse error.JsException;
}

fn namedProperty(self: *const Adapter, object: *const v8.Value, name: []const u8) binding.Error!*const v8.Value {
    return getProperty(self, object, @ptrCast(try utf8Handle(self, name)));
}

/// GetMethod(value, @@iterator). The getter runs exactly once. Shared with
/// Core's `WebIDLSequence`.
pub fn iteratorMethod(isolate: *v8.Isolate, context: *const v8.Context, value: *const v8.Value) error{ TypeError, JsException }!?*const v8.Value {
    if (!v8.v8__Value__IsObject(value)) return null;
    const key = v8.v8__Symbol__GetIterator(isolate) orelse return error.JsException;
    const method = v8.v8__Object__Get(@ptrCast(value), context, @ptrCast(key)) orelse return error.JsException;
    if (v8.v8__Value__IsUndefined(method) or v8.v8__Value__IsNull(method)) return null;
    if (!v8.v8__Value__IsFunction(method)) return error.TypeError;
    return method;
}

/// Call a zero-argument method; `method` must already be known callable.
pub fn callNoArgs(context: *const v8.Context, method: *const v8.Value, receiver: *const v8.Value) error{JsException}!*const v8.Value {
    return v8.v8__Function__Call(@ptrCast(method), context, receiver, 0, null) orelse error.JsException;
}

/// Close an iterator after an abrupt sequence conversion. The original
/// conversion failure remains authoritative: errors raised while reading or
/// calling `return` are caught and discarded, as required by IteratorClose.
/// This helper deliberately owns no handle beyond the current V8 scope.
fn closeIterator(self: *const Adapter, iterator: *const v8.Value) void {
    var close_try_catch: v8.TryCatch = undefined;
    v8.v8__TryCatch__CONSTRUCT(&close_try_catch, self.runtime.isolate);
    defer v8.v8__TryCatch__DESTRUCT(&close_try_catch);

    const key = utf8Handle(self, "return") catch return;
    const method = v8.v8__Object__Get(@ptrCast(iterator), self.runtime.context, @ptrCast(key)) orelse return;
    if (v8.v8__Value__IsNull(method) or v8.v8__Value__IsUndefined(method)) return;
    if (!v8.v8__Value__IsFunction(method)) return;
    _ = v8.v8__Function__Call(@ptrCast(method), self.runtime.context, iterator, 0, null);
}

fn sequenceFromMethod(userdata: *anyopaque, value: *const v8.Value, method: *const v8.Value, descriptor: *const binding.TypeDescriptor, kind: binding.ConversionKind) binding.Error!binding.NativeValue {
    const self = fromUserdata(userdata);
    if (descriptor.arguments.len != 1) return error.Unsupported;
    const iterator = try callNoArgs(self.runtime.context, method, value);
    if (!v8.v8__Value__IsObject(iterator)) return error.TypeError;

    // The iterator is owned by this conversion until normal exhaustion. A
    // getter, next(), element conversion, or allocation can all fail; every
    // such path must close the iterator exactly once before returning.
    var conversion_try_catch: v8.TryCatch = undefined;
    v8.v8__TryCatch__CONSTRUCT(&conversion_try_catch, self.runtime.isolate);
    defer v8.v8__TryCatch__DESTRUCT(&conversion_try_catch);
    var completed = false;
    defer {
        if (!completed) {
            closeIterator(self, iterator);
            if (v8.v8__TryCatch__HasCaught(&conversion_try_catch)) {
                _ = v8.v8__TryCatch__ReThrow(&conversion_try_catch);
            }
        }
    }

    const next = try namedProperty(self, iterator, "next");
    if (!v8.v8__Value__IsFunction(next)) return error.TypeError;

    var elements: std.ArrayList(binding.NativeValue) = .empty;
    errdefer elements.deinit(self.runtime.allocator);
    while (true) {
        const step = try callNoArgs(self.runtime.context, next, iterator);
        if (!v8.v8__Value__IsObject(step)) return error.TypeError;
        if (v8.v8__Value__BooleanValue(try namedProperty(self, step, "done"), self.runtime.isolate)) break;
        if (elements.items.len == max_sequence_length) return error.RangeError;
        const item = try namedProperty(self, step, "value");
        const converted = try convertNested(userdata, item, descriptor.arguments[0]);
        elements.append(self.runtime.allocator, converted) catch |err| return failure(err);
    }
    const sequence = binding.SequenceValue{
        .elements = elements.items,
        .allocator = self.runtime.allocator,
    };
    completed = true;
    return .{ .kind = kind, .value = switch (kind) {
        .frozen_array => .{ .frozen_array = sequence },
        .observable_array => .{ .observable_array = sequence },
        else => .{ .sequence = sequence },
    } };
}

fn sequenceValue(userdata: *anyopaque, value: *const v8.Value, parameter: *const binding.Parameter) binding.Error!binding.NativeValue {
    const self = fromUserdata(userdata);
    const method = try iteratorMethod(self.runtime.isolate, self.runtime.context, value) orelse return error.TypeError;
    return sequenceFromMethod(userdata, value, method, &parameter.type_descriptor, parameter.kind);
}

/// Own enumerable string keys in property order. Enumerable symbol keys are
/// skipped by the V8 wrapper rather than rejected as WebIDL specifies.
fn recordValue(userdata: *anyopaque, value: *const v8.Value, descriptor: *const binding.TypeDescriptor) binding.Error!binding.NativeValue {
    const self = fromUserdata(userdata);
    if (descriptor.arguments.len != 2) return error.Unsupported;
    if (!v8.v8__Value__IsObject(value)) return error.TypeError;
    const context = self.runtime.context;
    const names = v8.v8__Object__GetOwnPropertyNames(@ptrCast(value), context) orelse return error.JsException;
    const len = v8.v8__Array__Length(names);
    const entries = self.runtime.allocator.alloc(binding.RecordEntry, len) catch |err| return failure(err);
    const empty: binding.NativeValue = .{ .kind = .null, .value = .null };
    for (entries) |*entry| entry.* = .{ .key = empty, .value = empty };
    errdefer {
        for (entries) |*entry| {
            binding.releaseNativeValue(userdata, &entry.key);
            binding.releaseNativeValue(userdata, &entry.value);
        }
        self.runtime.allocator.free(entries);
    }
    for (entries, 0..) |*entry, index| {
        const name = v8.v8__Object__GetIndex(@ptrCast(names), context, @intCast(index)) orelse return error.JsException;
        const key: *const v8.Value = @ptrCast(try strictString(self, name));
        entry.key = try convertNested(userdata, key, descriptor.arguments[0]);
        entry.value = try convertNested(userdata, try getProperty(self, value, key), descriptor.arguments[1]);
    }
    return .{ .kind = .record, .value = .{ .record = .{ .entries = entries, .allocator = self.runtime.allocator } } };
}

fn enumerationValue(self: *const Adapter, value: *const v8.Value, descriptor: *const binding.TypeDescriptor) binding.Error!binding.NativeValue {
    const units = try readUtf16(self, value);
    defer self.runtime.allocator.free(units);
    for (descriptor.values, 0..) |candidate, index| {
        const expected = std.unicode.utf8ToUtf16LeAlloc(self.runtime.allocator, candidate) catch |err| return failure(err);
        defer self.runtime.allocator.free(expected);
        if (std.mem.eql(u16, units, expected)) return .{ .kind = .enumeration, .value = .{ .enumeration = index } };
    }
    return error.TypeError;
}

const BranchFilter = *const fn (kind: binding.ConversionKind) bool;

fn isStringKind(kind: binding.ConversionKind) bool {
    return switch (kind) {
        .dom_string, .usv_string, .byte_string, .enumeration => true,
        else => false,
    };
}

fn isNumberKind(kind: binding.ConversionKind) bool {
    return switch (kind) {
        .byte, .octet, .short, .unsigned_short, .long, .unsigned_long, .long_long, .unsigned_long_long, .float, .unrestricted_float, .double, .unrestricted_double => true,
        else => false,
    };
}

fn isBooleanKind(kind: binding.ConversionKind) bool {
    return kind == .boolean;
}

fn isBigIntKind(kind: binding.ConversionKind) bool {
    return kind == .bigint;
}

fn findBranch(descriptor: *const binding.TypeDescriptor, filter: BranchFilter) ?usize {
    for (descriptor.arguments, 0..) |member, index| if (filter(member.kind)) return index;
    return null;
}

fn findKind(descriptor: *const binding.TypeDescriptor, kind: binding.ConversionKind) ?usize {
    for (descriptor.arguments, 0..) |member, index| if (member.kind == kind) return index;
    return null;
}

/// Whether an object value selects this platform-object or function member
/// without running any user code.
fn matchesObjectMember(self: *const Adapter, value: *const v8.Value, member: binding.TypeDescriptor) bool {
    const is_view = v8.v8__Value__IsArrayBufferView(value);
    const typed = typedKind(value);
    return switch (member.kind) {
        .interface => if (self.interfaces) |interfaces| interfaces.isBranded(interfaces.context, bindingValue(value), member.name) else false,
        .array_buffer => v8.v8__Value__IsArrayBuffer(value),
        .shared_array_buffer => v8.v8__Value__IsSharedArrayBuffer(value),
        .data_view => is_view and typed == null,
        .array_buffer_view => is_view,
        .buffer_source => is_view or v8.v8__Value__IsArrayBuffer(value),
        .callback_function => v8.v8__Value__IsFunction(value),
        .promise => v8.v8__Value__IsPromise(value),
        else => typed != null and expectedTypedKind(member.kind) == typed,
    };
}

fn unionBranch(userdata: *anyopaque, index: usize, converted: binding.NativeValue) binding.Error!binding.NativeValue {
    const self = fromUserdata(userdata);
    const nested = self.runtime.allocator.create(binding.NativeValue) catch |err| return failure(err);
    nested.* = converted;
    return .{ .kind = .union_type, .value = .{ .union_type = .{ .branch = index, .value = nested } } };
}

fn convertBranch(userdata: *anyopaque, value: *const v8.Value, descriptor: *const binding.TypeDescriptor, index: usize) binding.Error!binding.NativeValue {
    return unionBranch(userdata, index, try convertNested(userdata, value, descriptor.arguments[index]));
}

/// https://webidl.spec.whatwg.org/#es-union with a flattened member list.
/// The branch is selected before any conversion, so user code is not retried.
fn unionValue(userdata: *anyopaque, value: *const v8.Value, descriptor: *const binding.TypeDescriptor) binding.Error!binding.NativeValue {
    const self = fromUserdata(userdata);
    const is_undefined = v8.v8__Value__IsUndefined(value);
    if (is_undefined) {
        if (findKind(descriptor, .undefined)) |index| return convertBranch(userdata, value, descriptor, index);
    }
    if (is_undefined or v8.v8__Value__IsNull(value)) {
        var nullable = descriptor.nullable;
        for (descriptor.arguments) |member| nullable = nullable or member.nullable;
        if (nullable) return .{ .kind = .union_type, .value = .null };
        if (findKind(descriptor, .dictionary)) |index| return convertBranch(userdata, value, descriptor, index);
    } else if (v8.v8__Value__IsObject(value)) {
        for (descriptor.arguments, 0..) |member, index| {
            if (matchesObjectMember(self, value, member)) return convertBranch(userdata, value, descriptor, index);
        }
        const iterable = findKind(descriptor, .sequence) orelse findKind(descriptor, .frozen_array);
        if (iterable) |index| {
            if (try iteratorMethod(self.runtime.isolate, self.runtime.context, value)) |method| {
                const member = &descriptor.arguments[index];
                return unionBranch(userdata, index, try sequenceFromMethod(userdata, value, method, member, member.kind));
            }
        }
        for ([_]binding.ConversionKind{ .dictionary, .record, .callback_interface, .object }) |kind| {
            if (findKind(descriptor, kind)) |index| return convertBranch(userdata, value, descriptor, index);
        }
    }

    if (v8.v8__Value__IsBoolean(value)) {
        if (findBranch(descriptor, isBooleanKind)) |index| return convertBranch(userdata, value, descriptor, index);
    } else if (v8.v8__Value__IsNumber(value)) {
        if (findBranch(descriptor, isNumberKind)) |index| return convertBranch(userdata, value, descriptor, index);
    } else if (v8.v8__Value__IsBigInt(value)) {
        if (findBranch(descriptor, isBigIntKind)) |index| return convertBranch(userdata, value, descriptor, index);
    }
    for ([_]BranchFilter{ isStringKind, isNumberKind, isBooleanKind, isBigIntKind }) |filter| {
        if (findBranch(descriptor, filter)) |index| return convertBranch(userdata, value, descriptor, index);
    }
    return error.TypeError;
}

fn convert(userdata: *anyopaque, value: binding.Value, kind: binding.ConversionKind) binding.Error!binding.NativeValue {
    return convertDescriptor(userdata, value, &.{ .name = "", .kind = kind });
}

fn convertDescriptor(userdata: *anyopaque, value: binding.Value, parameter: *const binding.Parameter) binding.Error!binding.NativeValue {
    const self = fromUserdata(userdata);
    const raw = rawValue(value);
    if (parameter.nullable and v8.v8__Value__IsNull(raw)) return .{ .kind = parameter.kind, .value = .null };
    if (parameter.kind == .dictionary) return dictionaryValue(userdata, value, parameter);
    return switch (parameter.kind) {
        .sequence, .frozen_array, .observable_array => sequenceValue(userdata, raw, parameter),
        .record => recordValue(userdata, raw, &parameter.type_descriptor),
        .union_type => unionValue(userdata, raw, &parameter.type_descriptor),
        .enumeration => enumerationValue(self, raw, &parameter.type_descriptor),
        .any => .{ .kind = .any, .value = .{ .any_value = value } },
        .undefined => if (v8.v8__Value__IsUndefined(raw)) .{ .kind = .undefined, .value = .{ .undefined = value } } else error.TypeError,
        .null => if (v8.v8__Value__IsNull(raw)) .{ .kind = .null, .value = .null } else error.TypeError,
        .boolean => .{ .kind = .boolean, .value = .{ .boolean = v8.v8__Value__BooleanValue(raw, self.runtime.isolate) } },
        .byte, .octet, .short, .unsigned_short, .long, .unsigned_long, .long_long, .unsigned_long_long, .float, .unrestricted_float, .double, .unrestricted_double => numericValue(self, raw, parameter.kind, parameter.numeric_policy),
        .dom_string => .{ .kind = .dom_string, .value = .{ .dom_string = if (parameter.string_policy == .legacy_null_to_empty and v8.v8__Value__IsNull(raw)) &.{} else try readUtf16(self, raw) } },
        .usv_string => blk: {
            const raw_units = try readUtf16(self, raw);
            defer self.runtime.allocator.free(raw_units);
            const units = idl.strings.usvString(self.runtime.allocator, raw_units) catch |err| return failure(err);
            break :blk .{ .kind = .usv_string, .value = .{ .usv_string = units } };
        },
        .byte_string => blk: {
            const units = try readUtf16(self, raw);
            defer self.runtime.allocator.free(units);
            for (units) |unit| if (unit > 0xff) return error.TypeError;
            const bytes = self.runtime.allocator.alloc(u8, units.len) catch |err| return failure(err);
            for (bytes, units) |*out, unit| out.* = @intCast(unit);
            break :blk .{ .kind = .byte_string, .value = .{ .byte_string = bytes } };
        },
        .bigint => bigintValue(self, raw),
        .interface => if (try isInstanceOf(userdata, value, &parameter.type_descriptor))
            .{ .kind = .interface, .value = .{ .interface = .{ .value = value } } }
        else
            error.TypeError,
        .callback_function => if (v8.v8__Value__IsFunction(raw)) .{ .kind = .callback_function, .value = .{ .callback_function = .{ .value = value } } } else error.TypeError,
        .callback_interface => if (v8.v8__Value__IsObject(raw)) .{ .kind = .callback_interface, .value = .{ .callback_interface = .{ .value = value } } } else error.TypeError,
        .object => if (v8.v8__Value__IsObject(raw)) .{ .kind = .object, .value = .{ .object = value } } else error.TypeError,
        .promise => if (v8.v8__Value__IsPromise(raw)) .{ .kind = .promise, .value = .{ .promise = value } } else error.TypeError,
        .int8_array, .uint8_array, .uint8_clamped_array, .int16_array, .uint16_array, .int32_array, .uint32_array, .float16_array, .float32_array, .float64_array, .bigint64_array, .biguint64_array => typedArrayValue(self, value, parameter.kind, parameter.buffer_policy),
        .array_buffer, .shared_array_buffer, .data_view, .array_buffer_view, .buffer_source => bufferSourceValue(self, value, parameter.kind, parameter.buffer_policy),
        else => error.Unsupported,
    };
}

fn defaultValue(self: *const Adapter, literal: []const u8) binding.Error!binding.Value {
    if (std.mem.eql(u8, literal, "undefined")) return bindingValue(v8.v8__Undefined(self.runtime.isolate).?);
    if (std.mem.eql(u8, literal, "Infinity")) return bindingValue(try numberHandle(self, std.math.inf(f64)));
    if (std.mem.eql(u8, literal, "-Infinity")) return bindingValue(try numberHandle(self, -std.math.inf(f64)));
    if (std.mem.eql(u8, literal, "NaN")) return bindingValue(try numberHandle(self, std.math.nan(f64)));
    var sign: f64 = 1;
    var digits = literal;
    if (digits.len > 0 and digits[0] == '-') {
        sign = -1;
        digits = digits[1..];
    } else if (digits.len > 0 and digits[0] == '+') {
        digits = digits[1..];
    }
    const radix: ?u8 = if (std.mem.startsWith(u8, digits, "0x") or std.mem.startsWith(u8, digits, "0X")) 16 else if (std.mem.startsWith(u8, digits, "0o") or std.mem.startsWith(u8, digits, "0O")) 8 else null;
    if (radix) |base| {
        const integer = std.fmt.parseInt(u64, digits[2..], base) catch return error.TypeError;
        return bindingValue(try numberHandle(self, sign * @as(f64, @floatFromInt(integer))));
    }
    const source = try utf8Handle(self, literal);
    return bindingValue(v8.v8__JSON__Parse(self.runtime.context, source) orelse return error.JsException);
}

fn stringHandle(self: *const Adapter, units: []const u16) binding.Error!*const v8.Value {
    return @ptrCast(v8.v8__String__NewFromTwoByte(self.runtime.isolate, units.ptr, v8.kNormal, @intCast(units.len)) orelse return error.TypeError);
}

fn byteStringHandle(self: *const Adapter, bytes: []const u8) binding.Error!*const v8.Value {
    return @ptrCast(v8.v8__String__NewFromOneByte(self.runtime.isolate, bytes.ptr, v8.kNormal, @intCast(bytes.len)) orelse return error.TypeError);
}

fn numberHandle(self: *const Adapter, number: f64) binding.Error!*const v8.Value {
    return @ptrCast(v8.v8__Number__New(self.runtime.isolate, number) orelse return error.TypeError);
}

fn convertDefaultDescriptor(userdata: *anyopaque, literal: []const u8, parameter: *const binding.Parameter) binding.Error!binding.NativeValue {
    const self = fromUserdata(userdata);
    if (parameter.kind == .dictionary) {
        const absent = bindingValue(v8.v8__Undefined(self.runtime.isolate).?);
        return dictionaryValue(userdata, absent, parameter);
    }
    return convertDescriptor(userdata, try defaultValue(self, literal), parameter);
}

fn toJs(userdata: *anyopaque, value: *const binding.NativeValue) binding.Error!binding.Value {
    return bindingValue(try toHandle(userdata, value, null));
}

fn toJsTypeDescriptor(userdata: *anyopaque, value: *const binding.NativeValue, descriptor: *const binding.TypeDescriptor) binding.Error!binding.Value {
    return bindingValue(try toHandle(userdata, value, descriptor));
}

fn childDescriptor(descriptor: ?*const binding.TypeDescriptor, index: usize) ?*const binding.TypeDescriptor {
    const parent = descriptor orelse return null;
    return if (index < parent.arguments.len) &parent.arguments[index] else null;
}

fn fieldDescriptor(descriptor: ?*const binding.TypeDescriptor, name: []const u8) ?*const binding.TypeDescriptor {
    const parent = descriptor orelse return null;
    for (parent.fields) |*field| if (std.mem.eql(u8, field.name, name)) return &field.type_descriptor;
    return null;
}

fn defineProperty(self: *const Adapter, object: *const v8.Object, key: *const v8.Value, property: *const v8.Value) binding.Error!void {
    var defined: v8.MaybeBool = undefined;
    v8.v8__Object__DefineOwnProperty(object, self.runtime.context, @ptrCast(key), property, 0, &defined);
    if (!defined.has_value) return error.JsException;
    if (!defined.value) return error.TypeError;
}

fn arrayHandle(userdata: *anyopaque, elements: []const binding.NativeValue, descriptor: ?*const binding.TypeDescriptor) binding.Error!*const v8.Value {
    const self = fromUserdata(userdata);
    if (elements.len > std.math.maxInt(c_int)) return error.RangeError;
    const array = v8.v8__Array__New(self.runtime.isolate, @intCast(elements.len)) orelse return error.TypeError;
    for (elements, 0..) |*element, index| {
        const handle = try toHandle(userdata, element, childDescriptor(descriptor, 0));
        var set: v8.MaybeBool = undefined;
        v8.v8__Object__SetAtIndex(@ptrCast(array), self.runtime.context, @intCast(index), handle, &set);
        if (!set.has_value) return error.JsException;
    }
    return @ptrCast(array);
}

fn recordHandle(userdata: *anyopaque, entries: []const binding.RecordEntry, descriptor: ?*const binding.TypeDescriptor) binding.Error!*const v8.Value {
    const self = fromUserdata(userdata);
    const object = v8.v8__Object__New(self.runtime.isolate) orelse return error.TypeError;
    for (entries) |*entry| {
        const key = try toHandle(userdata, &entry.key, childDescriptor(descriptor, 0));
        const property = try toHandle(userdata, &entry.value, childDescriptor(descriptor, 1));
        try defineProperty(self, object, key, property);
    }
    return @ptrCast(object);
}

fn dictionaryHandle(userdata: *anyopaque, fields: []const binding.DictionaryField, descriptor: ?*const binding.TypeDescriptor) binding.Error!*const v8.Value {
    const self = fromUserdata(userdata);
    const object = v8.v8__Object__New(self.runtime.isolate) orelse return error.TypeError;
    for (fields) |*field| {
        if (!field.present) continue;
        const property = try toHandle(userdata, &field.value, fieldDescriptor(descriptor, field.name));
        const name = try utf8Handle(self, field.name);
        try defineProperty(self, object, @ptrCast(name), property);
    }
    return @ptrCast(object);
}

fn toHandle(userdata: *anyopaque, value: *const binding.NativeValue, descriptor: ?*const binding.TypeDescriptor) binding.Error!*const v8.Value {
    const self = fromUserdata(userdata);
    const handle: ?*const v8.Value = switch (value.value) {
        .void, .undefined => v8.v8__Undefined(self.runtime.isolate),
        .null => v8.v8__Null(self.runtime.isolate),
        .any_value => |item| rawValue(item),
        .object => |item| rawValue(item),
        .interface => |item| rawValue(item.value),
        .callback_function => |item| rawValue(item.value),
        .callback_interface => |item| rawValue(item.value),
        .promise => |item| rawValue(item),
        .typed_array => |item| rawValue(item.value),
        .buffer_source => |item| rawValue(item.value),
        .boolean => |item| if (item) v8.v8__True(self.runtime.isolate) else v8.v8__False(self.runtime.isolate),
        .byte => |item| try numberHandle(self, item),
        .octet => |item| try numberHandle(self, item),
        .short => |item| try numberHandle(self, item),
        .unsigned_short => |item| try numberHandle(self, item),
        .long => |item| try numberHandle(self, item),
        .unsigned_long => |item| try numberHandle(self, item),
        .long_long => |item| try numberHandle(self, @as(f64, @floatFromInt(item))),
        .unsigned_long_long => |item| try numberHandle(self, @as(f64, @floatFromInt(item))),
        .float, .unrestricted_float, .double, .unrestricted_double => |item| try numberHandle(self, item),
        .dom_string, .usv_string => |units| try stringHandle(self, units),
        .byte_string => |bytes| try byteStringHandle(self, bytes),
        .bigint => |item| try bigintHandle(self, item),
        .dictionary => |dictionary| try dictionaryHandle(userdata, dictionary.fields, descriptor),
        .sequence, .frozen_array, .observable_array => |sequence| try arrayHandle(userdata, sequence.elements, descriptor),
        .record => |record| try recordHandle(userdata, record.entries, descriptor),
        .union_type => |item| blk: {
            const nested = item.value orelse break :blk v8.v8__Null(self.runtime.isolate);
            break :blk try toHandle(userdata, nested, childDescriptor(descriptor, item.branch));
        },
        .enumeration => |index| blk: {
            const enumeration = descriptor orelse return error.Unsupported;
            if (index >= enumeration.values.len) return error.TypeError;
            break :blk @ptrCast(try utf8Handle(self, enumeration.values[index]));
        },
        else => return error.Unsupported,
    };
    return handle orelse error.TypeError;
}

fn isUint8Array(userdata: *anyopaque, value: binding.Value) binding.Error!bool {
    _ = userdata;
    return v8.v8__Value__IsUint8Array(rawValue(value));
}

fn undefinedValue(userdata: *anyopaque) binding.Error!binding.Value {
    return bindingValue(v8.v8__Undefined(fromUserdata(userdata).runtime.isolate).?);
}

fn reportError(userdata: *anyopaque, error_code: binding.Error) void {
    fromUserdata(userdata).last_error = error_code;
}

test "typed-array descriptors map to their exact V8 kind" {
    const cases = .{
        .{ binding.ConversionKind.int8_array, binding.TypedArrayKind.int8, @as(usize, 1) },
        .{ binding.ConversionKind.uint8_array, binding.TypedArrayKind.uint8, @as(usize, 1) },
        .{ binding.ConversionKind.uint8_clamped_array, binding.TypedArrayKind.uint8_clamped, @as(usize, 1) },
        .{ binding.ConversionKind.int16_array, binding.TypedArrayKind.int16, @as(usize, 2) },
        .{ binding.ConversionKind.uint16_array, binding.TypedArrayKind.uint16, @as(usize, 2) },
        .{ binding.ConversionKind.int32_array, binding.TypedArrayKind.int32, @as(usize, 4) },
        .{ binding.ConversionKind.uint32_array, binding.TypedArrayKind.uint32, @as(usize, 4) },
        .{ binding.ConversionKind.float16_array, binding.TypedArrayKind.float16, @as(usize, 2) },
        .{ binding.ConversionKind.float32_array, binding.TypedArrayKind.float32, @as(usize, 4) },
        .{ binding.ConversionKind.float64_array, binding.TypedArrayKind.float64, @as(usize, 8) },
        .{ binding.ConversionKind.bigint64_array, binding.TypedArrayKind.bigint64, @as(usize, 8) },
        .{ binding.ConversionKind.biguint64_array, binding.TypedArrayKind.biguint64, @as(usize, 8) },
    };
    inline for (cases) |case| {
        try std.testing.expectEqual(case[1], expectedTypedKind(case[0]).?);
        try std.testing.expectEqual(case[2], elementSize(case[1]));
    }
    try std.testing.expect(expectedTypedKind(.buffer_source) == null);
}

test "IDL numeric conversion policy names are preserved" {
    try std.testing.expectEqual(idl.conversion.Mode.modulo, numeric(.modulo));
    try std.testing.expectEqual(idl.conversion.Mode.clamp, numeric(.clamp));
    try std.testing.expectEqual(idl.conversion.Mode.enforce_range, numeric(.enforce_range));
}
