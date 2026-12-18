//! Core host adapter for the engine-neutral executable WebIDL ABI.
//!
//! This adapter intentionally stays synchronous and call-scoped. It converts
//! borrowed V8 values through the existing Local/Value primitives and leaves
//! exception reporting to the surrounding Caller callback, which already owns
//! TryCatch and terminal-path cleanup.

const idl = @import("koko_idl");
const js = @import("js.zig");

const Adapter = @This();

local: *const js.Local,
last_error: ?idl.binding.Error = null,

pub fn host(self: *Adapter) idl.binding.Host {
    return .{
        .userdata = @ptrCast(self),
        .typeOf = typeOf,
        .convert = convert,
        .toJs = toJs,
        .reportError = reportError,
    };
}

/// Convert a borrowed Core value into the engine-neutral handle token. The
/// token is valid only for the active V8 callback and must not be persisted.
pub fn toBindingValue(_: *const Adapter, value: js.Value) idl.binding.Value {
    return .{ .handle = @constCast(@as(*const anyopaque, @ptrCast(value.handle))) };
}

pub fn fromBindingValue(self: *const Adapter, value: idl.binding.Value) js.Value {
    return .{
        .local = self.local,
        .handle = @ptrCast(value.handle),
    };
}

/// Interface brand checks must happen before argument conversion. Callers
/// should use this helper from the generated/native dispatch callback rather
/// than accepting every object-shaped receiver.
pub fn requireBrand(self: *const Adapter, comptime T: type, value: idl.binding.Value) idl.binding.Error!void {
    const receiver = self.fromBindingValue(value);
    if (receiver.isBranded(T)) return;
    if (@hasDecl(js.bridge.Struct(T).JsApi.Meta, "empty_with_no_proto") and
        receiver.isInstanceOf(js.bridge.Struct(T).JsApi.Meta.name)) return;
    return error.TypeError;
}

fn fromUserdata(userdata: *anyopaque) *Adapter {
    return @ptrCast(@alignCast(userdata));
}

fn conversionFailure(err: anyerror) idl.binding.Error {
    return switch (err) {
        error.TypeError => error.TypeError,
        error.JsException => error.JsException,
        else => error.Exception,
    };
}

fn typeOf(userdata: *anyopaque, value: idl.binding.Value) idl.binding.Error!idl.binding.ValueKind {
    const self = fromUserdata(userdata);
    const js_value = self.fromBindingValue(value);
    if (js_value.isUndefined()) return .undefined;
    if (js_value.isNull()) return .null;
    if (js_value.isFunction()) return .function;
    if (js_value.isObject()) return .object;
    if (js_value.isBoolean()) return .boolean;
    if (js_value.isNumber()) return .number;
    if (js_value.isString() != null) return .string;
    return error.Unsupported;
}

fn convert(userdata: *anyopaque, value: idl.binding.Value, kind: idl.binding.ConversionKind) idl.binding.Error!idl.binding.NativeValue {
    const self = fromUserdata(userdata);
    const js_value = self.fromBindingValue(value);
    return switch (kind) {
        .boolean => .{ .kind = .boolean, .value = .{ .boolean = js_value.toBool() }, .source = value },
        .long => .{ .kind = .long, .value = .{ .long = js_value.toI32() catch |err| return conversionFailure(err) }, .source = value },
        .dom_string => .{ .kind = .dom_string, .value = .{ .string = js_value.toStringSliceWithAlloc(self.local.call_arena) catch |err| return conversionFailure(err) }, .source = value },
        .usv_string => .{ .kind = .usv_string, .value = .{ .string = js.WebIDLString.usvString(js_value) catch |err| return conversionFailure(err) }, .source = value },
        .object => if (js_value.isObject())
            .{ .kind = .object, .value = .{ .object = value }, .source = value }
        else
            error.TypeError,
        .typed_array_u8 => if (js_value.isUint8Array())
            .{ .kind = .typed_array_u8, .value = .{ .object = value }, .source = value }
        else
            error.TypeError,
        .void => error.InvalidBinding,
    };
}

fn toJs(userdata: *anyopaque, value: *const idl.binding.NativeValue) idl.binding.Error!idl.binding.Value {
    const self = fromUserdata(userdata);
    const js_value = switch (value.value) {
        .void => try self.local.zigValueToJs({}, .{}),
        .object => |object| self.fromBindingValue(.{ .handle = object.handle }),
        .boolean => |boolean| self.local.zigValueToJs(boolean, .{}) catch return error.Exception,
        .long => |long| self.local.zigValueToJs(long, .{}) catch return error.Exception,
        .string => |string| self.local.zigValueToJs(js.DomString{ .bytes = string }, .{}) catch return error.Exception,
    };
    return self.toBindingValue(js_value);
}

fn reportError(userdata: *anyopaque, error_code: idl.binding.Error) void {
    fromUserdata(userdata).last_error = error_code;
}

test "adapter keeps binding values borrowed and reports binding errors" {
    // The V8-backed conversion path is exercised by Core's runtime tests. This
    // compile-time contract keeps the public ABI visible without constructing
    // an isolate in the engine-neutral unit-test suite.
    comptime {
        _ = Adapter.host;
        _ = Adapter.requireBrand;
    }
}
