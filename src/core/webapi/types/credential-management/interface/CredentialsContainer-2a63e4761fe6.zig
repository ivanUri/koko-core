// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: credential-management.idl:24
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CredentialsContainer",
    .name = "CredentialsContainer",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "credential-management.idl",
    .source_line = 24,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CredentialsContainer/operation/create/1ac6bf2dd2c21c35ff78136c", .name = "create", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"create\",\"static\":false,\"special\":[],\"type\":\"Promise<Credential?>\",\"returnType\":\"Promise<Credential?>\",\"arguments\":[{\"type\":\"CredentialCreationOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/Credential", .kind = .interface, .native_kind = .reference, .idl = "Credential", .name = "Credential", .nullable = true } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/Credential", .kind = .interface, .native_kind = .reference, .idl = "Credential", .name = "Credential", .nullable = true } } }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/CredentialCreationOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "CredentialCreationOptions", .name = "CredentialCreationOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "credential-management.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "CredentialsContainer/operation/get/ffd0a06c646089457128d049", .name = "get", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"get\",\"static\":false,\"special\":[],\"type\":\"Promise<Credential?>\",\"returnType\":\"Promise<Credential?>\",\"arguments\":[{\"type\":\"CredentialRequestOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/Credential", .kind = .interface, .native_kind = .reference, .idl = "Credential", .name = "Credential", .nullable = true } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/Credential", .kind = .interface, .native_kind = .reference, .idl = "Credential", .name = "Credential", .nullable = true } } }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/CredentialRequestOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "CredentialRequestOptions", .name = "CredentialRequestOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "credential-management.idl", .source_line = 25, .structural_status = .integrated },
        structural.Member{ .id = "CredentialsContainer/operation/preventSilentAccess/47f5e3c981597a0c7e065cb2", .name = "preventSilentAccess", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"preventSilentAccess\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "credential-management.idl", .source_line = 28, .structural_status = .integrated },
        structural.Member{ .id = "CredentialsContainer/operation/store/afe3c3ce81a880d6cf97bdce", .name = "store", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"store\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"Credential\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{ .{ .name = "credential", .type = .{ .id = "webref/interface/Credential", .kind = .interface, .native_kind = .reference, .idl = "Credential", .name = "Credential", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "credential-management.idl", .source_line = 26, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/html/navigator_extras.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
