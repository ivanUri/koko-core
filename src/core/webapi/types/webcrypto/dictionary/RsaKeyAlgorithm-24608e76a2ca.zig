// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcrypto.idl:167
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RsaKeyAlgorithm",
    .name = "RsaKeyAlgorithm",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcrypto.idl",
    .source_line = 167,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "KeyAlgorithm",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/RsaKeyAlgorithm/dictionary-member/modulusLength/45b41a5fd89aadea776dbc1f", .name = "modulusLength", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"modulusLength\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 168, .structural_status = .integrated },
        .{ .id = "dictionary/RsaKeyAlgorithm/dictionary-member/publicExponent/e1c6bf777cdeb102a953d719", .name = "publicExponent", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"publicExponent\",\"static\":false,\"special\":[],\"type\":\"BigInteger\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "BigInteger", .name = "BigInteger", .nullable = false, .target = .{ .kind = .builtin, .native_kind = .reference, .idl = "Uint8Array", .name = "Uint8Array", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 169, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
