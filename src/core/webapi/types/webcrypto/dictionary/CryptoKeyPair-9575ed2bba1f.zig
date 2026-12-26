// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcrypto.idl:153
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CryptoKeyPair",
    .name = "CryptoKeyPair",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcrypto.idl",
    .source_line = 153,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/CryptoKeyPair/dictionary-member/privateKey/49ec086cc9ba8db10bb89bdd", .name = "privateKey", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"privateKey\",\"static\":false,\"special\":[],\"type\":\"CryptoKey\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CryptoKey", .kind = .interface, .native_kind = .reference, .idl = "CryptoKey", .name = "CryptoKey", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 155, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CryptoKeyPair/dictionary-member/publicKey/44dcc9086223bc7b743cfc29", .name = "publicKey", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"publicKey\",\"static\":false,\"special\":[],\"type\":\"CryptoKey\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CryptoKey", .kind = .interface, .native_kind = .reference, .idl = "CryptoKey", .name = "CryptoKey", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 154, .structural_status = .integrated }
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
