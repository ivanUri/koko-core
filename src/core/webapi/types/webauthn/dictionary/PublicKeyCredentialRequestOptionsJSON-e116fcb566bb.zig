// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webauthn.idl:121
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PublicKeyCredentialRequestOptionsJSON",
    .name = "PublicKeyCredentialRequestOptionsJSON",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webauthn.idl",
    .source_line = 121,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PublicKeyCredentialRequestOptionsJSON/dictionary-member/allowCredentials/c2669b3827841c2336d039f8", .name = "allowCredentials", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"allowCredentials\",\"static\":false,\"special\":[],\"type\":\"sequence<PublicKeyCredentialDescriptorJSON>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/PublicKeyCredentialDescriptorJSON", .kind = .dictionary, .native_kind = .dictionary, .idl = "PublicKeyCredentialDescriptorJSON", .name = "PublicKeyCredentialDescriptorJSON", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "webauthn.idl", .source_line = 125, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PublicKeyCredentialRequestOptionsJSON/dictionary-member/challenge/845cb53066ac8d81f3eff6ff", .name = "challenge", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"challenge\",\"static\":false,\"special\":[],\"type\":\"Base64URLString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/Base64URLString", .kind = .typedef, .native_kind = .typedef, .idl = "Base64URLString", .name = "Base64URLString", .nullable = false, .target = &.{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 122, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PublicKeyCredentialRequestOptionsJSON/dictionary-member/extensions/9c01c8ba697023fe1e5ce24f", .name = "extensions", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"extensions\",\"static\":false,\"special\":[],\"type\":\"AuthenticationExtensionsClientInputsJSON\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/AuthenticationExtensionsClientInputsJSON", .kind = .dictionary, .native_kind = .dictionary, .idl = "AuthenticationExtensionsClientInputsJSON", .name = "AuthenticationExtensionsClientInputsJSON", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 128, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PublicKeyCredentialRequestOptionsJSON/dictionary-member/hints/8eb497a91eb7ba9607d538f4", .name = "hints", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"hints\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "webauthn.idl", .source_line = 127, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PublicKeyCredentialRequestOptionsJSON/dictionary-member/rpId/83e7ca3f8ca1db9d39c361df", .name = "rpId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rpId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 124, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PublicKeyCredentialRequestOptionsJSON/dictionary-member/timeout/9f9bdc8e11c3b7f0d9d0c560", .name = "timeout", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"timeout\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 123, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PublicKeyCredentialRequestOptionsJSON/dictionary-member/userVerification/2c0f8d3287d005570a37bb7b", .name = "userVerification", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"userVerification\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"preferred\"", .source_file = "webauthn.idl", .source_line = 126, .structural_status = .integrated }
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
