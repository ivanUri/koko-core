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
    if (!std.mem.eql(u8, self.receiver_name, descriptor.name)) return error.Unsupported;
    const check = self.brand orelse return error.Unsupported;
    return check(self, value);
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

/// V8 roots the input/output handle for the duration of the call. The view
/// borrows a byte range; the temporary C++ shared_ptr is released immediately.
/// No user code may run between converting the destination and consuming it.
pub fn uint8Array(self: *const Adapter, value: js.Value) binding.Error!binding.NativeValue {
    if (!value.isUint8Array()) return error.TypeError;
    const v8 = js.v8;
    const view: *const v8.ArrayBufferView = @ptrCast(value.handle);
    const buffer = v8.v8__ArrayBufferView__Buffer(view) orelse return error.TypeError;
    const offset = v8.v8__ArrayBufferView__ByteOffset(view);
    const len = v8.v8__ArrayBufferView__ByteLength(view);
    var backing = v8.v8__ArrayBuffer__GetBackingStore(buffer);
    defer v8.std__shared_ptr__v8__BackingStore__reset(&backing);
    const store = v8.std__shared_ptr__v8__BackingStore__get(&backing) orelse return error.TypeError;
    if (v8.v8__BackingStore__IsShared(store)) return error.TypeError;
    const capacity = v8.v8__BackingStore__ByteLength(store);
    if (offset > capacity or len > capacity - offset) return error.TypeError;
    const bytes = if (len == 0) "" else blk: {
        const data = v8.v8__BackingStore__Data(store) orelse return error.TypeError;
        const base: [*]const u8 = @ptrCast(data);
        break :blk base[offset..][0..len];
    };
    // The pinned V8 C ABI does not expose WasDetached/IsResizableByUserJavaScript.
    // Full BufferSource capability is deliberately not advertised by this pilot.
    return .{
        .kind = .uint8_array,
        .value = .{ .typed_array = .{
            .kind = .uint8,
            .value = self.toBindingValue(value),
            .bytes = bytes,
            .byte_offset = offset,
            .byte_length = len,
            .element_size = 1,
        } },
    };
}

fn convert(userdata: *anyopaque, value: binding.Value, kind: binding.ConversionKind) binding.Error!binding.NativeValue {
    return convertDescriptor(userdata, value, &.{ .name = "", .kind = kind });
}

fn convertDescriptor(userdata: *anyopaque, value: binding.Value, parameter: *const binding.Parameter) binding.Error!binding.NativeValue {
    const self = fromUserdata(userdata);
    const js_value = self.fromBindingValue(value);
    if (parameter.nullable and js_value.isNullOrUndefined()) {
        return .{ .kind = parameter.kind, .value = .null };
    }
    if (parameter.kind == .dictionary) {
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
                out.value = convertDescriptor(userdata, self.toBindingValue(property), &field_parameter) catch |err| return err;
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
            }
        }
        return .{ .kind = .dictionary, .value = .{ .dictionary = .{ .fields = fields, .allocator = null } } };
    }
    return switch (parameter.kind) {
        .boolean => .{ .kind = .boolean, .value = .{ .boolean = js_value.toBool() } },
        .long => blk: {
            const mode: idl.conversion.Mode = switch (parameter.numeric_policy) {
                .modulo => .modulo,
                .clamp => .clamp,
                .enforce_range => .enforce_range,
            };
            const number = js_value.toF64() catch |err| return conversionFailure(err);
            break :blk .{ .kind = .long, .value = .{ .long = idl.conversion.integer(i32, number, mode) catch |err| return conversionFailure(err) } };
        },
        .dom_string => .{ .kind = .dom_string, .value = .{ .dom_string = if (parameter.string_policy == .legacy_null_to_empty and js_value.isNull()) &.{} else try self.readUtf16(js_value) } },
        .usv_string => blk: {
            const raw = try self.readUtf16(js_value);
            defer self.local.call_arena.free(raw);
            const units = idl.strings.usvString(self.local.call_arena, raw) catch |err| return conversionFailure(err);
            break :blk .{ .kind = .usv_string, .value = .{ .usv_string = units } };
        },
        .object => if (js_value.isObject()) .{ .kind = .object, .value = .{ .object = value } } else error.TypeError,
        .uint8_array => self.uint8Array(js_value),
        else => error.Unsupported,
    };
}

fn convertDefaultDescriptor(_: *anyopaque, literal: []const u8, parameter: *const binding.Parameter) binding.Error!binding.NativeValue {
    // The migrated fixture has exactly one default: optional USVString = "".
    if (parameter.kind == .usv_string and std.mem.eql(u8, literal, "\"\""))
        return .{ .kind = .usv_string, .value = .{ .usv_string = &.{} } };
    if (parameter.kind == .dom_string and std.mem.eql(u8, literal, "\"utf-8\""))
        return .{ .kind = .dom_string, .value = .{ .dom_string = &.{ 'u', 't', 'f', '-', '8' } } };
    if (parameter.kind == .boolean and std.mem.eql(u8, literal, "false"))
        return .{ .kind = .boolean, .value = .{ .boolean = false } };
    if (parameter.kind == .dictionary and std.mem.eql(u8, literal, "{}"))
        return .{ .kind = .dictionary, .value = .{ .dictionary = .{ .fields = &.{}, .allocator = null } } };
    return error.Unsupported;
}

fn toJs(userdata: *anyopaque, value: *const binding.NativeValue) binding.Error!binding.Value {
    const self = fromUserdata(userdata);
    const local = self.local;
    const js_value = switch (value.value) {
        .void => js.Value{ .local = local, .handle = local.isolate.initUndefined() },
        .undefined => js.Value{ .local = local, .handle = local.isolate.initUndefined() },
        .null => js.Value{ .local = local, .handle = local.isolate.initNull() },
        .object => |item| self.fromBindingValue(item),
        .interface => |item| self.fromBindingValue(item.value),
        .typed_array => |item| self.fromBindingValue(item.value),
        .boolean => |item| local.zigValueToJs(item, .{}) catch |err| return conversionFailure(err),
        .long => |item| local.zigValueToJs(item, .{}) catch |err| return conversionFailure(err),
        .unsigned_long_long => |item| local.zigValueToJs(@as(f64, @floatFromInt(item)), .{}) catch |err| return conversionFailure(err),
        .dom_string, .usv_string => |units| local.zigValueToJs(units, .{}) catch |err| return conversionFailure(err),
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
