// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: media-capabilities.idl:92
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MediaCapabilitiesDecodingInfo",
    .name = "MediaCapabilitiesDecodingInfo",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "media-capabilities.idl",
    .source_line = 92,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "MediaCapabilitiesInfo",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MediaCapabilitiesDecodingInfo/dictionary-member/configuration/8aa309733aeacc1e49164c5f", .name = "configuration", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"configuration\",\"static\":false,\"special\":[],\"type\":\"MediaDecodingConfiguration\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/MediaDecodingConfiguration", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaDecodingConfiguration", .name = "MediaDecodingConfiguration", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-capabilities.idl", .source_line = 94, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaCapabilitiesDecodingInfo/dictionary-member/keySystemAccess/e043ae20a95fccb1e75c0a25", .name = "keySystemAccess", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"keySystemAccess\",\"static\":false,\"special\":[],\"type\":\"MediaKeySystemAccess?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/MediaKeySystemAccess", .kind = .interface, .native_kind = .reference, .idl = "MediaKeySystemAccess", .name = "MediaKeySystemAccess", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-capabilities.idl", .source_line = 93, .structural_status = .integrated }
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
