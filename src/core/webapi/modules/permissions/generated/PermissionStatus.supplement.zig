// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/permissions/Permissions.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "PermissionStatus";
pub const definition_id = "webref/interface/PermissionStatus";
pub const owner = "src/core/webapi/modules/permissions/Permissions.zig";
pub const missing_members = &.{
    structural.Member{ .id = "PermissionStatus/attribute/onchange/6691fb272de23bff31c272f5", .name = "onchange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onchange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/permissions.json", .source_line = 0, .structural_status = .typed },
};

pub const unverified_members = &.{
    structural.Member{ .id = "PermissionStatus/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/permissions.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "PermissionStatus/attribute/state/374014d2031e0a2d77d22fa1", .name = "state", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"state\",\"static\":false,\"special\":[],\"type\":\"PermissionState\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/PermissionState", .kind = .@"enum", .native_kind = .@"enum", .idl = "PermissionState", .name = "PermissionState", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/permissions.json", .source_line = 0, .structural_status = .typed },
};
