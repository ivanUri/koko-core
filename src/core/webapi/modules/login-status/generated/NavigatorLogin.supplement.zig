// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/credential-management/credentials_api.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "NavigatorLogin";
pub const definition_id = "webref/interface/NavigatorLogin";
pub const owner = "src/core/webapi/modules/credential-management/credentials_api.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "NavigatorLogin/operation/setStatus/87f7fe9b6c190b92c1cd79e8", .name = "setStatus", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"setStatus\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"LoginStatus\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{ .{ .name = "status", .type = .{ .id = "webref/enum/LoginStatus", .kind = .@"enum", .native_kind = .@"enum", .idl = "LoginStatus", .name = "LoginStatus", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/login-status.json", .source_line = 0, .structural_status = .typed },
};
