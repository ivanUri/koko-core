// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fedcm.idl:137
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/IdentityProvider",
    .name = "IdentityProvider",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "fedcm.idl",
    .source_line = 137,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "IdentityProvider/operation/close/8dcb6ddae7b6039e3bf98667", .name = "close", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"close\",\"static\":true,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = true, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 138, .structural_status = .integrated },
        structural.Member{ .id = "IdentityProvider/operation/getUserInfo/f0b7fbf939ffd0b2f24d6c5b", .name = "getUserInfo", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getUserInfo\",\"static\":true,\"special\":[],\"type\":\"Promise<sequence<IdentityUserInfo>>\",\"returnType\":\"Promise<sequence<IdentityUserInfo>>\",\"arguments\":[{\"type\":\"IdentityProviderConfig\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = true, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .arguments = &.{ .{ .name = "config", .type = .{ .id = "webref/dictionary/IdentityProviderConfig", .kind = .dictionary, .native_kind = .dictionary, .idl = "IdentityProviderConfig", .name = "IdentityProviderConfig", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "fedcm.idl", .source_line = 140, .structural_status = .integrated },
        structural.Member{ .id = "IdentityProvider/operation/resolve/940ff91a4ca10144704ff64c", .name = "resolve", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"resolve\",\"static\":true,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"any\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"IdentityResolveOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = true, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{ .{ .name = "token", .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/IdentityResolveOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "IdentityResolveOptions", .name = "IdentityResolveOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "fedcm.idl", .source_line = 139, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/credential-management/credentials_api.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
