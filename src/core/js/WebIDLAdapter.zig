//! Call-scoped V8 host for the standalone executable WebIDL ABI.
//! Unsupported descriptor kinds fail explicitly; no engine handle is retained.
const std = @import("std");
const idl = @import("koko_idl");
const js = @import("js.zig");
const binding = idl.binding;
const Adapter = @This();

local: *const js.Local,
receiver_name: []const u8 = "",
brand: ?*const fn (*const Adapter, binding.Value) bool = null,
last_error: ?binding.Error = null,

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
    return .{
        .userdata = @ptrCast(self),
        .typeOf = typeOf,
        .convert = convert,
        .convertDescriptor = convertDescriptor,
        .convertDefaultDescriptor = convertDefaultDescriptor,
        .toJs = toJs,
        .isInstanceOf = isInstanceOf,
        .isUint8Array = isUint8Array,
        .undefinedValue = undefinedValue,
        .reportError = reportError,
    };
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

fn fromUserdata(userdata: *anyopaque) *Adapter {
    return @ptrCast(@alignCast(userdata));
}

pub fn conversionFailure(err: anyerror) binding.Error {
    return switch (err) {
        error.TypeError => error.TypeError,
        error.RangeError => error.RangeError,
        error.OutOfMemory => error.OutOfMemory,
        error.JsException => error.JsException,
        else => error.Exception,
    };
}

fn isInstanceOf(userdata: *anyopaque, value: binding.Value, descriptor: *const binding.TypeDescriptor) binding.Error!bool {
    const self = fromUserdata(userdata);
    if (descriptor.name.len == 0) return error.Unsupported;
    return self.fromBindingValue(value).isBrandedName(descriptor.name);
}

fn isUint8Array(userdata: *anyopaque, value: binding.Value) binding.Error!bool {
    return fromUserdata(userdata).fromBindingValue(value).isUint8Array();
}

fn undefinedValue(userdata: *anyopaque) binding.Error!binding.Value {
    const self = fromUserdata(userdata);
    return self.toBindingValue(.{ .local = self.local, .handle = self.local.isolate.initUndefined() });
}

fn typeOf(userdata: *anyopaque, value: binding.Value) binding.Error!binding.ValueKind {
    const js_value = fromUserdata(userdata).fromBindingValue(value);
    if (js_value.isUndefined()) return .undefined;
    if (js_value.isNull()) return .null;
    if (js_value.isFunction()) return .function;
    if (js_value.isObject()) return .object;
    if (js_value.isBoolean()) return .boolean;
    if (js_value.isNumber()) return .number;
    if (js_value.isBigInt()) return .bigint;
    if (js_value.isSymbol()) return .symbol;
    if (js_value.isString() != null) return .string;
    return error.Unsupported;
}

fn readUtf16(self: *const Adapter, value: js.Value) binding.Error![]u16 {
    const str = js.WebIDLString.strictString(value) catch |err| return conversionFailure(err);
    const len: usize = @intCast(js.v8.v8__String__Length(str.handle));
    const units = try self.local.call_arena.alloc(u16, len);
    if (len != 0) js.v8.v8__String__WriteUtf16(str.handle, self.local.isolate.handle, 0, @intCast(len), units.ptr);
    return units;
}

fn typedArrayKind(value: js.Value) ?binding.TypedArrayKind {
    if (value.isInt8Array()) return .int8;
    if (value.isUint8Array()) return .uint8;
    if (value.isUint8ClampedArray()) return .uint8_clamped;
    if (value.isInt16Array()) return .int16;
    if (value.isUint16Array()) return .uint16;
    if (value.isInt32Array()) return .int32;
    if (value.isUint32Array()) return .uint32;
    if (value.isFloat16Array()) return .float16;
    if (value.isFloat32Array()) return .float32;
    if (value.isFloat64Array()) return .float64;
    if (value.isBigInt64Array()) return .bigint64;
    if (value.isBigUint64Array()) return .biguint64;
    return null;
}

fn typedArrayKindForConversion(kind: binding.ConversionKind) ?binding.TypedArrayKind {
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

fn typedArrayElementSize(kind: binding.TypedArrayKind) usize {
    return switch (kind) {
        .int8, .uint8, .uint8_clamped => 1,
        .int16, .uint16, .float16 => 2,
        .int32, .uint32, .float32 => 4,
        .float64, .bigint64, .biguint64 => 8,
    };
}

/// Convert a typed array into a call-scoped snapshot. The JS handle remains
/// rooted by the caller, while the native byte range is owned by call_arena;
/// no NativeValue returned by this adapter borrows a temporary shared_ptr.
fn typedArrayValue(self: *const Adapter, value: js.Value, expected: binding.ConversionKind, policy: binding.BufferSourcePolicy) binding.Error!binding.NativeValue {
    const actual = typedArrayKind(value) orelse return error.TypeError;
    const wanted = typedArrayKindForConversion(expected) orelse return error.Unsupported;
    if (actual != wanted) return error.TypeError;
    const v8 = js.v8;
    const view: *const v8.ArrayBufferView = @ptrCast(value.handle);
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
        const base: [*]const u8 = @ptrCast(data);
        const copy = self.local.call_arena.alloc(u8, len) catch |err| return conversionFailure(err);
        @memcpy(copy, base[offset..][0..len]);
        break :blk copy;
    };
    return .{
        .kind = expected,
        .lifetime = .context_bound,
        .value = .{ .typed_array = .{
            .kind = actual,
            .value = self.toBindingValue(value),
            .bytes = bytes,
            .byte_offset = offset,
            .byte_length = len,
            .element_size = typedArrayElementSize(actual),
            .shared = shared,
            .resizable = resizable,
            .detached = detached,
        } },
    };
}

/// Commit bytes produced by a native output operation back to the rooted JS
/// view. Input conversion remains snapshot-based, while writable WebIDL
/// parameters use this explicit commit point so ownership is never implicit.
pub fn writeTypedArrayBytes(self: *const Adapter, typed: *const binding.TypedArrayValue) binding.Error!void {
    const value = self.fromBindingValue(typed.value);
    if (!value.isTypedArray()) return error.TypeError;
    const view: *const js.v8.ArrayBufferView = @ptrCast(value.handle);
    const buffer = js.v8.v8__ArrayBufferView__GetBuffer(view) orelse return error.TypeError;
    if (js.v8.v8__ArrayBufferBase__WasDetached(buffer)) return error.TypeError;
    const offset = js.v8.v8__ArrayBufferView__ByteOffset(view);
    const len = js.v8.v8__ArrayBufferView__ByteLength(view);
    if (offset != typed.byte_offset or len != typed.byte_length or typed.bytes.len != len) return error.TypeError;
    var backing = js.v8.v8__ArrayBufferBase__GetBackingStore(buffer);
    defer js.v8.std__shared_ptr__v8__BackingStore__reset(&backing);
    const store = js.v8.std__shared_ptr__v8__BackingStore__get(&backing) orelse return error.TypeError;
    const capacity = js.v8.v8__BackingStore__ByteLength(store);
    if (offset > capacity or len > capacity - offset) return error.TypeError;
    if (len == 0) return;
    const data = js.v8.v8__BackingStore__Data(store) orelse return error.TypeError;
    const target: [*]u8 = @ptrCast(data);
    @memcpy(target[offset..][0..len], typed.bytes);
}

fn bufferSourceValue(self: *const Adapter, value: js.Value, expected: binding.ConversionKind, policy: binding.BufferSourcePolicy) binding.Error!binding.NativeValue {
    const v8 = js.v8;
    var buffer: *const v8.ArrayBufferBase = undefined;
    var offset: usize = 0;
    var len: usize = 0;
    var kind: binding.BufferSourceKind = undefined;

    if (value.isArrayBufferView()) {
        const view: *const v8.ArrayBufferView = @ptrCast(value.handle);
        buffer = v8.v8__ArrayBufferView__GetBuffer(view) orelse return error.TypeError;
        offset = v8.v8__ArrayBufferView__ByteOffset(view);
        len = v8.v8__ArrayBufferView__ByteLength(view);
        kind = if (typedArrayKind(value) != null) .array_buffer_view else .data_view;
    } else if (value.isArrayBuffer()) {
        buffer = @ptrCast(value.handle);
        len = v8.v8__ArrayBufferBase__ByteLength(buffer);
        kind = .array_buffer;
    } else if (value.isSharedArrayBuffer()) {
        buffer = @ptrCast(value.handle);
        len = v8.v8__ArrayBufferBase__ByteLength(buffer);
        kind = .shared_array_buffer;
    } else return error.TypeError;

    const detached = v8.v8__ArrayBufferBase__WasDetached(buffer);
    if (detached) return error.TypeError;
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
        const base: [*]const u8 = @ptrCast(data);
        const copy = self.local.call_arena.alloc(u8, len) catch |err| return conversionFailure(err);
        @memcpy(copy, base[offset..][0..len]);
        break :blk copy;
    };
    return .{
        .kind = expected,
        .lifetime = .context_bound,
        .value = .{ .buffer_source = .{
            .kind = kind,
            .value = self.toBindingValue(value),
            .bytes = bytes,
            .byte_offset = offset,
            .byte_length = len,
            .shared = shared,
            .resizable = resizable,
            .detached = detached,
        } },
    };
}

fn numericMode(policy: binding.NumericPolicy) idl.conversion.Mode {
    return switch (policy) {
        .modulo => .modulo,
        .clamp => .clamp,
        .enforce_range => .enforce_range,
    };
}

fn numericValue(value: js.Value, kind: binding.ConversionKind, policy: binding.NumericPolicy) binding.Error!binding.NativeValue {
    const number = value.toF64() catch |err| return conversionFailure(err);
    const mode = numericMode(policy);
    return switch (kind) {
        .byte => .{ .kind = kind, .value = .{ .byte = idl.conversion.integer(i8, number, mode) catch |err| return conversionFailure(err) } },
        .octet => .{ .kind = kind, .value = .{ .octet = idl.conversion.integer(u8, number, mode) catch |err| return conversionFailure(err) } },
        .short => .{ .kind = kind, .value = .{ .short = idl.conversion.integer(i16, number, mode) catch |err| return conversionFailure(err) } },
        .unsigned_short => .{ .kind = kind, .value = .{ .unsigned_short = idl.conversion.integer(u16, number, mode) catch |err| return conversionFailure(err) } },
        .long => .{ .kind = kind, .value = .{ .long = idl.conversion.integer(i32, number, mode) catch |err| return conversionFailure(err) } },
        .unsigned_long => .{ .kind = kind, .value = .{ .unsigned_long = idl.conversion.integer(u32, number, mode) catch |err| return conversionFailure(err) } },
        .long_long => .{ .kind = kind, .value = .{ .long_long = idl.conversion.integer(i64, number, mode) catch |err| return conversionFailure(err) } },
        .unsigned_long_long => .{ .kind = kind, .value = .{ .unsigned_long_long = idl.conversion.integer(u64, number, mode) catch |err| return conversionFailure(err) } },
        .float => .{ .kind = kind, .value = .{ .float = idl.conversion.floating(f32, number, true) catch |err| return conversionFailure(err) } },
        .unrestricted_float => .{ .kind = kind, .value = .{ .unrestricted_float = idl.conversion.floating(f32, number, false) catch |err| return conversionFailure(err) } },
        .double => .{ .kind = kind, .value = .{ .double = idl.conversion.floating(f64, number, true) catch |err| return conversionFailure(err) } },
        .unrestricted_double => .{ .kind = kind, .value = .{ .unrestricted_double = idl.conversion.floating(f64, number, false) catch |err| return conversionFailure(err) } },
        else => error.Unsupported,
    };
}

fn bigintValue(self: *const Adapter, value: js.Value) binding.Error!binding.NativeValue {
    if (!value.isBigInt()) return error.TypeError;
    const bigint: *const js.v8.BigInt = @ptrCast(value.handle);
    const word_count_raw = js.v8.v8__BigInt__WordCount(bigint);
    if (word_count_raw < 0) return error.Exception;
    const word_count: usize = @intCast(word_count_raw);
    const allocator = self.local.ctx.env.allocator;
    const limbs = allocator.alloc(u64, word_count) catch |err| return conversionFailure(err);
    errdefer allocator.free(limbs);

    var sign_bit: c_int = 0;
    var capacity: c_int = word_count_raw;
    js.v8.v8__BigInt__ToWordsArray(bigint, &sign_bit, &capacity, limbs.ptr);
    if (capacity != word_count_raw) return error.Exception;
    return .{
        .kind = .bigint,
        .value = .{ .bigint = .{
            .negative = sign_bit != 0 and word_count != 0,
            .limbs = limbs,
            .allocator = allocator,
        } },
    };
}

fn bigintToJs(self: *const Adapter, value: binding.BigInt) binding.Error!js.Value {
    if (value.limbs.len > std.math.maxInt(c_int)) return error.RangeError;
    const handle = js.v8.v8__BigInt__NewFromWords(
        self.local.handle,
        @intFromBool(value.negative and value.limbs.len != 0),
        @intCast(value.limbs.len),
        value.limbs.ptr,
    ) orelse return error.TypeError;
    return .{ .local = self.local, .handle = @ptrCast(handle) };
}

fn defaultLiteralValue(self: *const Adapter, literal: []const u8) binding.Error!js.Value {
    if (std.mem.eql(u8, literal, "undefined")) return .{ .local = self.local, .handle = self.local.isolate.initUndefined() };
    if (std.mem.eql(u8, literal, "Infinity")) return .{ .local = self.local, .handle = self.local.isolate.initNumber(std.math.inf(f64)).handle };
    if (std.mem.eql(u8, literal, "-Infinity")) return .{ .local = self.local, .handle = self.local.isolate.initNumber(-std.math.inf(f64)).handle };
    if (std.mem.eql(u8, literal, "NaN")) return .{ .local = self.local, .handle = self.local.isolate.initNumber(std.math.nan(f64)).handle };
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
        return .{ .local = self.local, .handle = self.local.isolate.initNumber(sign * @as(f64, @floatFromInt(integer))).handle };
    }
    return self.local.parseJSON(literal) catch |err| return conversionFailure(err);
}

/// No user code may run between converting the destination and consuming it.
pub fn uint8Array(self: *const Adapter, value: js.Value) binding.Error!binding.NativeValue {
    return typedArrayValue(self, value, .uint8_array, .{});
}

fn convert(userdata: *anyopaque, value: binding.Value, kind: binding.ConversionKind) binding.Error!binding.NativeValue {
    return convertDescriptor(userdata, value, &.{ .name = "", .kind = kind });
}

fn convertDescriptor(userdata: *anyopaque, value: binding.Value, parameter: *const binding.Parameter) binding.Error!binding.NativeValue {
    const self = fromUserdata(userdata);
    const js_value = self.fromBindingValue(value);
    if (parameter.nullable and js_value.isNull()) {
        return .{ .kind = parameter.kind, .value = .null };
    }
    if (parameter.kind == .dictionary) {
        if (js_value.isNullOrUndefined()) {
            return convertDefaultDescriptor(userdata, "{}", parameter);
        }
        if (!js_value.isObject()) return error.TypeError;
        const fields = self.local.call_arena.alloc(binding.DictionaryField, parameter.type_descriptor.fields.len) catch |err| return conversionFailure(err);
        for (fields, parameter.type_descriptor.fields) |*out, descriptor| {
            out.* = .{ .name = descriptor.name, .value = .{ .kind = descriptor.type_descriptor.kind, .value = .null }, .present = false };
            const object = js_value.toObject();
            if (object.has(descriptor.name)) {
                const property = object.get(descriptor.name) catch |err| return conversionFailure(err);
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
                if (property.isUndefined() and descriptor.default_value != null) {
                    out.value = convertDefaultDescriptor(userdata, descriptor.default_value.?, &field_parameter) catch |err| return err;
                } else {
                    out.value = convertDescriptor(userdata, self.toBindingValue(property), &field_parameter) catch |err| return err;
                }
                out.present = true;
            } else if (descriptor.default_value) |literal| {
                const field_parameter = binding.Parameter{
                    .name = descriptor.name,
                    .kind = descriptor.type_descriptor.kind,
                    .default_value = literal,
                    .type_descriptor = descriptor.type_descriptor,
                };
                out.value = convertDefaultDescriptor(userdata, literal, &field_parameter) catch |err| return err;
                out.present = true;
            } else if (descriptor.required) {
                return error.TypeError;
            }
        }
        return .{ .kind = .dictionary, .value = .{ .dictionary = .{ .fields = fields, .allocator = null } } };
    }
    return switch (parameter.kind) {
        .any => .{ .kind = .any, .value = .{ .any_value = value } },
        .undefined => if (js_value.isUndefined()) .{ .kind = .undefined, .value = .{ .undefined = value } } else error.TypeError,
        .null => if (js_value.isNull()) .{ .kind = .null, .value = .null } else error.TypeError,
        .boolean => .{ .kind = .boolean, .value = .{ .boolean = js_value.toBool() } },
        .byte, .octet, .short, .unsigned_short, .long, .unsigned_long, .long_long, .unsigned_long_long, .float, .unrestricted_float, .double, .unrestricted_double => numericValue(js_value, parameter.kind, parameter.numeric_policy),
        .dom_string => .{ .kind = .dom_string, .value = .{ .dom_string = if (parameter.string_policy == .legacy_null_to_empty and js_value.isNull()) &.{} else try self.readUtf16(js_value) } },
        .usv_string => blk: {
            const raw = try self.readUtf16(js_value);
            defer self.local.call_arena.free(raw);
            const units = idl.strings.usvString(self.local.call_arena, raw) catch |err| return conversionFailure(err);
            break :blk .{ .kind = .usv_string, .value = .{ .usv_string = units } };
        },
        .byte_string => .{ .kind = .byte_string, .value = .{ .byte_string = js.WebIDLString.byteString(js_value) catch |err| return conversionFailure(err) } },
        .bigint => bigintValue(self, js_value),
        .object => if (js_value.isObject()) .{ .kind = .object, .value = .{ .object = value } } else error.TypeError,
        .interface => if (isInstanceOf(userdata, value, &parameter.type_descriptor) catch |err| return err)
            .{ .kind = .interface, .value = .{ .interface = .{ .value = value } } }
        else
            error.TypeError,
        .callback_function => if (js_value.isFunction()) .{ .kind = .callback_function, .value = .{ .callback_function = .{ .value = value } } } else error.TypeError,
        .callback_interface => if (js_value.isObject()) .{ .kind = .callback_interface, .value = .{ .callback_interface = .{ .value = value } } } else error.TypeError,
        .promise => if (js_value.isPromise()) .{ .kind = .promise, .value = .{ .promise = value } } else error.TypeError,
        .int8_array, .uint8_array, .uint8_clamped_array, .int16_array, .uint16_array, .int32_array, .uint32_array, .float16_array, .float32_array, .float64_array, .bigint64_array, .biguint64_array => typedArrayValue(self, js_value, parameter.kind, parameter.buffer_policy),
        .array_buffer, .shared_array_buffer, .data_view, .array_buffer_view, .buffer_source => bufferSourceValue(self, js_value, parameter.kind, parameter.buffer_policy),
        else => error.Unsupported,
    };
}

fn convertDefaultDescriptor(userdata: *anyopaque, literal: []const u8, parameter: *const binding.Parameter) binding.Error!binding.NativeValue {
    const self = fromUserdata(userdata);
    const value = defaultLiteralValue(self, literal) catch |err| return err;
    return convertDescriptor(userdata, self.toBindingValue(value), parameter);
}

fn toJs(userdata: *anyopaque, value: *const binding.NativeValue) binding.Error!binding.Value {
    const self = fromUserdata(userdata);
    const local = self.local;
    const js_value = switch (value.value) {
        .void => js.Value{ .local = local, .handle = local.isolate.initUndefined() },
        .undefined => js.Value{ .local = local, .handle = local.isolate.initUndefined() },
        .null => js.Value{ .local = local, .handle = local.isolate.initNull() },
        .any_value => |item| self.fromBindingValue(item),
        .object => |item| self.fromBindingValue(item),
        .interface => |item| self.fromBindingValue(item.value),
        .callback_function => |item| self.fromBindingValue(item.value),
        .callback_interface => |item| self.fromBindingValue(item.value),
        .promise => |item| self.fromBindingValue(item),
        .typed_array => |item| self.fromBindingValue(item.value),
        .buffer_source => |item| self.fromBindingValue(item.value),
        .boolean => |item| local.zigValueToJs(item, .{}) catch |err| return conversionFailure(err),
        .byte => |item| local.zigValueToJs(item, .{}) catch |err| return conversionFailure(err),
        .octet => |item| local.zigValueToJs(item, .{}) catch |err| return conversionFailure(err),
        .short => |item| local.zigValueToJs(item, .{}) catch |err| return conversionFailure(err),
        .unsigned_short => |item| local.zigValueToJs(item, .{}) catch |err| return conversionFailure(err),
        .long => |item| local.zigValueToJs(item, .{}) catch |err| return conversionFailure(err),
        .unsigned_long => |item| local.zigValueToJs(item, .{}) catch |err| return conversionFailure(err),
        .long_long => |item| local.zigValueToJs(@as(f64, @floatFromInt(item)), .{}) catch |err| return conversionFailure(err),
        .unsigned_long_long => |item| local.zigValueToJs(@as(f64, @floatFromInt(item)), .{}) catch |err| return conversionFailure(err),
        .float, .unrestricted_float, .double, .unrestricted_double => |item| local.zigValueToJs(item, .{}) catch |err| return conversionFailure(err),
        .bigint => |item| try bigintToJs(self, item),
        .dom_string, .usv_string => |units| local.zigValueToJs(units, .{}) catch |err| return conversionFailure(err),
        .byte_string => |bytes| local.newOneByteString(bytes).toValue(),
        .dictionary => |dictionary| blk: {
            const object = local.newObject();
            for (dictionary.fields) |*field| {
                if (!field.present) continue;
                const property = self.fromBindingValue(try toJs(userdata, &field.value));
                if (!(object.defineOwnProperty(field.name, property, 0) orelse return error.JsException)) return error.TypeError;
            }
            break :blk object.toValue();
        },
        else => return error.Unsupported,
    };
    return self.toBindingValue(js_value);
}

fn reportError(userdata: *anyopaque, error_code: binding.Error) void {
    fromUserdata(userdata).last_error = error_code;
}

test "adapter exposes the call-scoped binding contract" {
    comptime {
        _ = Adapter.host;
        _ = Adapter.requireBrand;
    }
}

test "webidl_adapter maps every typed-array descriptor to its exact V8 kind" {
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
        try std.testing.expectEqual(case[1], typedArrayKindForConversion(case[0]).?);
        try std.testing.expectEqual(case[2], typedArrayElementSize(case[1]));
    }
    try std.testing.expect(typedArrayKindForConversion(.buffer_source) == null);
}

test "webidl_adapter preserves IDL numeric conversion policy names" {
    try std.testing.expectEqual(idl.conversion.Mode.modulo, numericMode(.modulo));
    try std.testing.expectEqual(idl.conversion.Mode.clamp, numericMode(.clamp));
    try std.testing.expectEqual(idl.conversion.Mode.enforce_range, numericMode(.enforce_range));
}
