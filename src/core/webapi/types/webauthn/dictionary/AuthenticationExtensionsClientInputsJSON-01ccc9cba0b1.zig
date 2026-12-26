// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webauthn.idl:114
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AuthenticationExtensionsClientInputsJSON",
    .name = "AuthenticationExtensionsClientInputsJSON",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webauthn.idl",
    .source_line = 114,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AuthenticationExtensionsClientInputsJSON/dictionary-member/appid/e285963ae1c2c7222d64af8b", .name = "appid", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"appid\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 315, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticationExtensionsClientInputsJSON/dictionary-member/appidExclude/7d783e89e4e19c0dc71ffb8e", .name = "appidExclude", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"appidExclude\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 329, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticationExtensionsClientInputsJSON/dictionary-member/credProps/59f19c25d6bcf6221d070c2f", .name = "credProps", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"credProps\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 343, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticationExtensionsClientInputsJSON/dictionary-member/largeBlob/e27db13e04f0aaf88f4058f7", .name = "largeBlob", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"largeBlob\",\"static\":false,\"special\":[],\"type\":\"AuthenticationExtensionsLargeBlobInputsJSON\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/AuthenticationExtensionsLargeBlobInputsJSON", .kind = .dictionary, .native_kind = .dictionary, .idl = "AuthenticationExtensionsLargeBlobInputsJSON", .name = "AuthenticationExtensionsLargeBlobInputsJSON", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 402, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticationExtensionsClientInputsJSON/dictionary-member/prf/82033a6926850bc1cddd29e6", .name = "prf", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"prf\",\"static\":false,\"special\":[],\"type\":\"AuthenticationExtensionsPRFInputsJSON\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/AuthenticationExtensionsPRFInputsJSON", .kind = .dictionary, .native_kind = .dictionary, .idl = "AuthenticationExtensionsPRFInputsJSON", .name = "AuthenticationExtensionsPRFInputsJSON", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 379, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticationExtensionsClientInputsJSON/dictionary-member/remoteClientDataJSON/88baf2874378e110b5d1287a", .name = "remoteClientDataJSON", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"remoteClientDataJSON\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 443, .structural_status = .integrated }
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
