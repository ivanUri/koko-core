// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcrypto.idl:206
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/EcdhKeyDeriveParams",
    .name = "EcdhKeyDeriveParams",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcrypto.idl",
    .source_line = 206,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "Algorithm",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/EcdhKeyDeriveParams/dictionary-member/public/8e9dad602813fed797e2aaa9", .name = "public", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"public\",\"static\":false,\"special\":[],\"type\":\"CryptoKey\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/CryptoKey", .kind = .interface, .native_kind = .reference, .idl = "CryptoKey", .name = "CryptoKey", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 207, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
