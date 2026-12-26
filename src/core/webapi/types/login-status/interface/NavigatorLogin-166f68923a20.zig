// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: login-status.idl:13
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/NavigatorLogin",
    .name = "NavigatorLogin",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "login-status.idl",
    .source_line = 13,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "NavigatorLogin/operation/setStatus/87f7fe9b6c190b92c1cd79e8", .name = "setStatus", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"setStatus\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"LoginStatus\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{.{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }} }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{.{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }} }, .arguments = &.{.{ .name = "status", .type = .{ .id = "webref/enum/LoginStatus", .kind = .@"enum", .native_kind = .@"enum", .idl = "LoginStatus", .name = "LoginStatus", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }}, .default_value = "", .source_file = "login-status.idl", .source_line = 14, .structural_status = .integrated }},
    .owner = "src/core/webapi/modules/credential-management/credentials_api.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
