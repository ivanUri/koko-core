// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcrypto.idl:163
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RsaHashedKeyGenParams",
    .name = "RsaHashedKeyGenParams",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcrypto.idl",
    .source_line = 163,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "RsaKeyGenParams",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/RsaHashedKeyGenParams/dictionary-member/hash/554f7b14bf6d39dc04347eca", .name = "hash", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"hash\",\"static\":false,\"special\":[],\"type\":\"HashAlgorithmIdentifier\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "HashAlgorithmIdentifier", .name = "HashAlgorithmIdentifier", .nullable = false, .target = .{ .kind = .typedef, .native_kind = .typedef, .idl = "AlgorithmIdentifier", .name = "AlgorithmIdentifier", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 164, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
