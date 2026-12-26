// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: media-capabilities.idl:97
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MediaCapabilitiesEncodingInfo",
    .name = "MediaCapabilitiesEncodingInfo",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "media-capabilities.idl",
    .source_line = 97,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "MediaCapabilitiesInfo",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/MediaCapabilitiesEncodingInfo/dictionary-member/configuration/8aa309733aeacc1e49164c5f", .name = "configuration", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"configuration\",\"static\":false,\"special\":[],\"type\":\"MediaEncodingConfiguration\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/MediaEncodingConfiguration", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaEncodingConfiguration", .name = "MediaEncodingConfiguration", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-capabilities.idl", .source_line = 98, .structural_status = .integrated }},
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
