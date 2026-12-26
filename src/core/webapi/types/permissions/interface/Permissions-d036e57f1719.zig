// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: permissions.idl:17
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Permissions",
    .name = "Permissions",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "permissions.idl",
    .source_line = 17,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Permissions/operation/query/8bc33b16d9e6947f3d2af3c1", .name = "query", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"query\",\"static\":false,\"special\":[],\"type\":\"Promise<PermissionStatus>\",\"returnType\":\"Promise<PermissionStatus>\",\"arguments\":[{\"type\":\"object\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/PermissionStatus", .kind = .interface, .native_kind = .reference, .idl = "PermissionStatus", .name = "PermissionStatus", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/PermissionStatus", .kind = .interface, .native_kind = .reference, .idl = "PermissionStatus", .name = "PermissionStatus", .nullable = false } } }, .arguments = &.{ .{ .name = "permissionDesc", .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "permissions.idl", .source_line = 18, .structural_status = .integrated },
        structural.Member{ .id = "Permissions/operation/request/7455cada6b141b56eb39232f", .name = "request", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"request\",\"static\":false,\"special\":[],\"type\":\"Promise<PermissionStatus>\",\"returnType\":\"Promise<PermissionStatus>\",\"arguments\":[{\"type\":\"object\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/PermissionStatus", .kind = .interface, .native_kind = .reference, .idl = "PermissionStatus", .name = "PermissionStatus", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/PermissionStatus", .kind = .interface, .native_kind = .reference, .idl = "PermissionStatus", .name = "PermissionStatus", .nullable = false } } }, .arguments = &.{ .{ .name = "permissionDesc", .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "permissions-request.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "Permissions/operation/revoke/2bfd3effa086b961d37ff3dc", .name = "revoke", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"revoke\",\"static\":false,\"special\":[],\"type\":\"Promise<PermissionStatus>\",\"returnType\":\"Promise<PermissionStatus>\",\"arguments\":[{\"type\":\"object\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/PermissionStatus", .kind = .interface, .native_kind = .reference, .idl = "PermissionStatus", .name = "PermissionStatus", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/PermissionStatus", .kind = .interface, .native_kind = .reference, .idl = "PermissionStatus", .name = "PermissionStatus", .nullable = false } } }, .arguments = &.{ .{ .name = "permissionDesc", .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "permissions-revoke.idl", .source_line = 7, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/permissions/Permissions.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
