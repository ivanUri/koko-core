// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: media-capabilities.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MediaConfiguration",
    .name = "MediaConfiguration",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "media-capabilities.idl",
    .source_line = 6,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/MediaConfiguration/dictionary-member/audio/0964ababc1810f0bdab6ec5f", .name = "audio", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"audio\",\"static\":false,\"special\":[],\"type\":\"AudioConfiguration\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "AudioConfiguration", .name = "AudioConfiguration", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-capabilities.idl", .source_line = 8, .structural_status = .integrated },
        .{ .id = "dictionary/MediaConfiguration/dictionary-member/video/4f6fa71b7c6d3c05a4cbc81a", .name = "video", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"video\",\"static\":false,\"special\":[],\"type\":\"VideoConfiguration\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "VideoConfiguration", .name = "VideoConfiguration", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-capabilities.idl", .source_line = 7, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
