// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webauthn.idl:137
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/UnknownCredentialOptions",
    .name = "UnknownCredentialOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webauthn.idl",
    .source_line = 137,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/UnknownCredentialOptions/dictionary-member/credentialId/ea7202d33ca0f6f6def44e24", .name = "credentialId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"credentialId\",\"static\":false,\"special\":[],\"type\":\"Base64URLString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/Base64URLString", .kind = .typedef, .native_kind = .typedef, .idl = "Base64URLString", .name = "Base64URLString", .nullable = false, .target = &.{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 139, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/UnknownCredentialOptions/dictionary-member/rpId/83e7ca3f8ca1db9d39c361df", .name = "rpId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rpId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 138, .structural_status = .integrated }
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
