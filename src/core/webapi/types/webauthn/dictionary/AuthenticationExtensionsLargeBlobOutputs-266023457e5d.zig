// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webauthn.idl:428
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AuthenticationExtensionsLargeBlobOutputs",
    .name = "AuthenticationExtensionsLargeBlobOutputs",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webauthn.idl",
    .source_line = 428,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AuthenticationExtensionsLargeBlobOutputs/dictionary-member/blob/c3a1c5b1188de7ba94b53544", .name = "blob", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"blob\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 430, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticationExtensionsLargeBlobOutputs/dictionary-member/supported/5bf90e231bc2b91f69144100", .name = "supported", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"supported\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 429, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticationExtensionsLargeBlobOutputs/dictionary-member/written/7f0fb7c260d1fcf25f0aaebe", .name = "written", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"written\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 431, .structural_status = .integrated }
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
