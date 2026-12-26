// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webauthn.idl:47
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AuthenticationResponseJSON",
    .name = "AuthenticationResponseJSON",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webauthn.idl",
    .source_line = 47,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AuthenticationResponseJSON/dictionary-member/authenticatorAttachment/8bfe1e2ce472946aab7d8fca", .name = "authenticatorAttachment", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"authenticatorAttachment\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 51, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticationResponseJSON/dictionary-member/clientExtensionResults/30499a602e5d311105b86889", .name = "clientExtensionResults", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"clientExtensionResults\",\"static\":false,\"special\":[],\"type\":\"AuthenticationExtensionsClientOutputsJSON\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/AuthenticationExtensionsClientOutputsJSON", .kind = .dictionary, .native_kind = .dictionary, .idl = "AuthenticationExtensionsClientOutputsJSON", .name = "AuthenticationExtensionsClientOutputsJSON", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 52, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticationResponseJSON/dictionary-member/id/ea5f400ac4b65e2542b71ef6", .name = "id", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 48, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticationResponseJSON/dictionary-member/rawId/a222e0ab0aef010f9bc4e33a", .name = "rawId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rawId\",\"static\":false,\"special\":[],\"type\":\"Base64URLString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/Base64URLString", .kind = .typedef, .native_kind = .typedef, .idl = "Base64URLString", .name = "Base64URLString", .nullable = false, .target = &.{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 49, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticationResponseJSON/dictionary-member/response/1d2327ee6e55fd763ae044ee", .name = "response", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"response\",\"static\":false,\"special\":[],\"type\":\"AuthenticatorAssertionResponseJSON\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/AuthenticatorAssertionResponseJSON", .kind = .dictionary, .native_kind = .dictionary, .idl = "AuthenticatorAssertionResponseJSON", .name = "AuthenticatorAssertionResponseJSON", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 50, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticationResponseJSON/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 53, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
