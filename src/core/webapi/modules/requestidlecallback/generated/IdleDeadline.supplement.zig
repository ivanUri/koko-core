// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/scheduling-apis/IdleDeadline.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "IdleDeadline";
pub const definition_id = "webref/interface/IdleDeadline";
pub const owner = "src/core/webapi/modules/scheduling-apis/IdleDeadline.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "IdleDeadline/attribute/didTimeout/e2b0fcb8b4a4f913a44658fe", .name = "didTimeout", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"didTimeout\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/requestidlecallback.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "IdleDeadline/operation/timeRemaining/7ebb9df6be3de4cf5fa889b2", .name = "timeRemaining", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"timeRemaining\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":\"DOMHighResTimeStamp\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/requestidlecallback.json", .source_line = 0, .structural_status = .typed },
};
