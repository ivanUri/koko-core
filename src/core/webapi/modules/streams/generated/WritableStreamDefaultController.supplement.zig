// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/streams/WritableStreamDefaultController.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "WritableStreamDefaultController";
pub const definition_id = "webref/interface/WritableStreamDefaultController";
pub const owner = "src/core/webapi/modules/streams/WritableStreamDefaultController.zig";
pub const missing_members = &.{
    structural.Member{ .id = "WritableStreamDefaultController/attribute/signal/3395010637651a255f7b6178", .name = "signal", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"signal\",\"static\":false,\"special\":[],\"type\":\"AbortSignal\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AbortSignal", .kind = .interface, .native_kind = .reference, .idl = "AbortSignal", .name = "AbortSignal", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 163, .structural_status = .typed },
};

pub const unverified_members = &.{
    structural.Member{ .id = "WritableStreamDefaultController/operation/error/e7ec6fe8dae1686ae118125d", .name = "error", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"error\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"any\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "e", .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "streams.idl", .source_line = 164, .structural_status = .typed },
};
