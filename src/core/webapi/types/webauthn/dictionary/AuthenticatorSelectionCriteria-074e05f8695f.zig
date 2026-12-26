// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webauthn.idl:210
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AuthenticatorSelectionCriteria",
    .name = "AuthenticatorSelectionCriteria",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webauthn.idl",
    .source_line = 210,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AuthenticatorSelectionCriteria/dictionary-member/authenticatorAttachment/8bfe1e2ce472946aab7d8fca", .name = "authenticatorAttachment", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"authenticatorAttachment\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 211, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticatorSelectionCriteria/dictionary-member/requireResidentKey/71d1944d86a8227ffda20879", .name = "requireResidentKey", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"requireResidentKey\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webauthn.idl", .source_line = 213, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticatorSelectionCriteria/dictionary-member/residentKey/ceb9af3c484c8ecb5a91713c", .name = "residentKey", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"residentKey\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 212, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticatorSelectionCriteria/dictionary-member/userVerification/2c0f8d3287d005570a37bb7b", .name = "userVerification", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"userVerification\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"preferred\"", .source_file = "webauthn.idl", .source_line = 214, .structural_status = .integrated }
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
