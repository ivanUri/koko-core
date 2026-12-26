// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: media-capabilities.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MediaDecodingConfiguration",
    .name = "MediaDecodingConfiguration",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "media-capabilities.idl",
    .source_line = 11,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "MediaConfiguration",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/MediaDecodingConfiguration/dictionary-member/keySystemConfiguration/784945d70b682e7861244861", .name = "keySystemConfiguration", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"keySystemConfiguration\",\"static\":false,\"special\":[],\"type\":\"MediaCapabilitiesKeySystemConfiguration\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MediaCapabilitiesKeySystemConfiguration", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaCapabilitiesKeySystemConfiguration", .name = "MediaCapabilitiesKeySystemConfiguration", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-capabilities.idl", .source_line = 13, .structural_status = .integrated }, structural.Member{ .id = "dictionary/MediaDecodingConfiguration/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"MediaDecodingType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/MediaDecodingType", .kind = .@"enum", .native_kind = .@"enum", .idl = "MediaDecodingType", .name = "MediaDecodingType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-capabilities.idl", .source_line = 12, .structural_status = .integrated } },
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
