// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webauthn.idl:235
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PublicKeyCredentialRequestOptions",
    .name = "PublicKeyCredentialRequestOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webauthn.idl",
    .source_line = 235,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PublicKeyCredentialRequestOptions/dictionary-member/allowCredentials/c2669b3827841c2336d039f8", .name = "allowCredentials", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"allowCredentials\",\"static\":false,\"special\":[],\"type\":\"sequence<PublicKeyCredentialDescriptor>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/PublicKeyCredentialDescriptor", .kind = .dictionary, .native_kind = .dictionary, .idl = "PublicKeyCredentialDescriptor", .name = "PublicKeyCredentialDescriptor", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "webauthn.idl", .source_line = 239, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PublicKeyCredentialRequestOptions/dictionary-member/challenge/845cb53066ac8d81f3eff6ff", .name = "challenge", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"challenge\",\"static\":false,\"special\":[],\"type\":\"BufferSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/BufferSource", .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = &.{ .id = "union/2fe6f6658704a537ea27557c", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 236, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PublicKeyCredentialRequestOptions/dictionary-member/extensions/9c01c8ba697023fe1e5ce24f", .name = "extensions", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"extensions\",\"static\":false,\"special\":[],\"type\":\"AuthenticationExtensionsClientInputs\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/AuthenticationExtensionsClientInputs", .kind = .dictionary, .native_kind = .dictionary, .idl = "AuthenticationExtensionsClientInputs", .name = "AuthenticationExtensionsClientInputs", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 242, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PublicKeyCredentialRequestOptions/dictionary-member/hints/8eb497a91eb7ba9607d538f4", .name = "hints", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"hints\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "webauthn.idl", .source_line = 241, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PublicKeyCredentialRequestOptions/dictionary-member/rpId/83e7ca3f8ca1db9d39c361df", .name = "rpId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rpId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 238, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PublicKeyCredentialRequestOptions/dictionary-member/timeout/9f9bdc8e11c3b7f0d9d0c560", .name = "timeout", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"timeout\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 237, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PublicKeyCredentialRequestOptions/dictionary-member/userVerification/2c0f8d3287d005570a37bb7b", .name = "userVerification", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"userVerification\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"preferred\"", .source_file = "webauthn.idl", .source_line = 240, .structural_status = .integrated }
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
