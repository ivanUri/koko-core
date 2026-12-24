//! Leaf V8 capability used by the production WebIDL binding host.
//!
//! This module intentionally depends only on V8 and koko-idl. The browser
//! facade supplies a realm's isolate/context and keeps its own object branding
//! policy outside this conversion layer. That makes the WebIDL ABI testable
//! without importing DOM, Page, networking, or the application umbrella.

const std = @import("std");
const v8 = @import("v8").c;
const idl = @import("koko_idl");
const binding = idl.binding;

pub const Runtime = struct {
    isolate: *v8.Isolate,
    context: *const v8.Context,
    allocator: std.mem.Allocator,
};

pub const Adapter = struct {
    runtime: Runtime,
    last_error: ?binding.Error = null,

    pub fn host(self: *Adapter) binding.Host {
        return .{
            .userdata = @ptrCast(self),
            .typeOf = typeOf,
            .convert = convert,
            .convertDescriptor = convertDescriptor,
            .convertDefaultDescriptor = convertDefaultDescriptor,
            .toJs = toJs,
            .isUint8Array = isUint8Array,
            .undefinedValue = undefinedValue,
            .reportError = reportError,
        };
    }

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

fn failure(err: anyerror) binding.Error {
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

fn convert(userdata: *anyopaque, value: binding.Value, kind: binding.ConversionKind) binding.Error!binding.NativeValue {
    return convertDescriptor(userdata, value, &.{ .name = "", .kind = kind });
}

fn convertDescriptor(userdata: *anyopaque, value: binding.Value, parameter: *const binding.Parameter) binding.Error!binding.NativeValue {
    const self = fromUserdata(userdata);
    const raw = rawValue(value);
    if (parameter.nullable and v8.v8__Value__IsNull(raw)) return .{ .kind = parameter.kind, .value = .null };
    return switch (parameter.kind) {
        .any => .{ .kind = .any, .value = .{ .any_value = value } },
        .undefined => if (v8.v8__Value__IsUndefined(raw)) .{ .kind = .undefined, .value = .{ .undefined = value } } else error.TypeError,
        .null => if (v8.v8__Value__IsNull(raw)) .{ .kind = .null, .value = .null } else error.TypeError,
        .boolean => .{ .kind = .boolean, .value = .{ .boolean = v8.v8__Value__BooleanValue(raw, self.runtime.isolate) } },
        .byte, .octet, .short, .unsigned_short, .long, .unsigned_long, .long_long, .unsigned_long_long, .float, .unrestricted_float, .double, .unrestricted_double => numericValue(self, raw, parameter.kind, parameter.numeric_policy),
        .dom_string => .{ .kind = .dom_string, .value = .{ .dom_string = try readUtf16(self, raw) } },
        .usv_string => blk: {
            const raw_units = try readUtf16(self, raw);
            const units = idl.strings.usvString(self.runtime.allocator, raw_units) catch |err| return failure(err);
            break :blk .{ .kind = .usv_string, .value = .{ .usv_string = units } };
        },
        .byte_string => blk: {
            const units = try readUtf16(self, raw);
            for (units) |unit| if (unit > 0xff) return error.TypeError;
            const bytes = self.runtime.allocator.alloc(u8, units.len) catch |err| return failure(err);
            for (bytes, units) |*out, unit| out.* = @intCast(unit);
            break :blk .{ .kind = .byte_string, .value = .{ .byte_string = bytes } };
        },
        .object => if (v8.v8__Value__IsObject(raw)) .{ .kind = .object, .value = .{ .object = value } } else error.TypeError,
        .promise => if (v8.v8__Value__IsPromise(raw)) .{ .kind = .promise, .value = .{ .promise = value } } else error.TypeError,
        .int8_array, .uint8_array, .uint8_clamped_array, .int16_array, .uint16_array, .int32_array, .uint32_array, .float16_array, .float32_array, .float64_array, .bigint64_array, .biguint64_array => typedArrayValue(self, value, parameter.kind, parameter.buffer_policy),
        .array_buffer, .shared_array_buffer, .data_view, .array_buffer_view, .buffer_source => bufferSourceValue(self, value, parameter.kind, parameter.buffer_policy),
        else => error.Unsupported,
    };
}

fn defaultValue(self: *const Adapter, literal: []const u8) binding.Error!binding.Value {
    if (std.mem.eql(u8, literal, "undefined")) return bindingValue(v8.v8__Undefined(self.runtime.isolate).?);
    if (std.mem.eql(u8, literal, "Infinity")) return bindingValue(@ptrCast(v8.v8__Number__New(self.runtime.isolate, std.math.inf(f64))));
    if (std.mem.eql(u8, literal, "-Infinity")) return bindingValue(@ptrCast(v8.v8__Number__New(self.runtime.isolate, -std.math.inf(f64))));
    if (std.mem.eql(u8, literal, "NaN")) return bindingValue(@ptrCast(v8.v8__Number__New(self.runtime.isolate, std.math.nan(f64))));
    const number = std.fmt.parseFloat(f64, literal) catch return error.TypeError;
    return bindingValue(@ptrCast(v8.v8__Number__New(self.runtime.isolate, number)));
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
    return convertDescriptor(userdata, try defaultValue(self, literal), parameter);
}

fn toJs(userdata: *anyopaque, value: *const binding.NativeValue) binding.Error!binding.Value {
    const self = fromUserdata(userdata);
    const handle: *const v8.Value = switch (value.value) {
        .void, .undefined => v8.v8__Undefined(self.runtime.isolate),
        .null => v8.v8__Null(self.runtime.isolate),
        .any_value => |item| rawValue(item),
        .object => |item| rawValue(item),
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
        else => return error.Unsupported,
    } orelse return error.TypeError;
    return bindingValue(handle);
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
