// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcrypto.idl:237
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HmacImportParams",
    .name = "HmacImportParams",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcrypto.idl",
    .source_line = 237,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "Algorithm",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/HmacImportParams/dictionary-member/hash/554f7b14bf6d39dc04347eca", .name = "hash", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"hash\",\"static\":false,\"special\":[],\"type\":\"HashAlgorithmIdentifier\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "HashAlgorithmIdentifier", .name = "HashAlgorithmIdentifier", .nullable = false, .target = .{ .kind = .typedef, .native_kind = .typedef, .idl = "AlgorithmIdentifier", .name = "AlgorithmIdentifier", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 238, .structural_status = .integrated },
        .{ .id = "dictionary/HmacImportParams/dictionary-member/length/4a776683b7c5d03734db0c1d", .name = "length", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 239, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
