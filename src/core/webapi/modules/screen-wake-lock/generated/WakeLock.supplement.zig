// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/html/navigator_extras.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "WakeLock";
pub const definition_id = "webref/interface/WakeLock";
pub const owner = "src/core/webapi/modules/html/navigator_extras.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "WakeLock/operation/request/de201cc2d15fcc517b2d77ea", .name = "request", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"request\",\"static\":false,\"special\":[],\"type\":\"Promise<WakeLockSentinel>\",\"returnType\":\"Promise<WakeLockSentinel>\",\"arguments\":[{\"type\":\"WakeLockType\",\"optional\":true,\"variadic\":false,\"default\":\"\\\"screen\\\"\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/WakeLockSentinel", .kind = .interface, .native_kind = .reference, .idl = "WakeLockSentinel", .name = "WakeLockSentinel", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/WakeLockSentinel", .kind = .interface, .native_kind = .reference, .idl = "WakeLockSentinel", .name = "WakeLockSentinel", .nullable = false } } }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "webref/enum/WakeLockType", .kind = .@"enum", .native_kind = .@"enum", .idl = "WakeLockType", .name = "WakeLockType", .nullable = false }, .optional = true, .variadic = false, .default_value = "\"screen\"", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/screen-wake-lock.json", .source_line = 0, .structural_status = .typed },
};
