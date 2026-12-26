// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediasession.idl:72
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MediaMetadataInit",
    .name = "MediaMetadataInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "mediasession.idl",
    .source_line = 72,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MediaMetadataInit/dictionary-member/album/3ea9701ecfc3a06e9f0e89ba", .name = "album", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"album\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "mediasession.idl", .source_line = 75, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaMetadataInit/dictionary-member/artist/48dd7c32413f3f766b9c03c8", .name = "artist", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"artist\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "mediasession.idl", .source_line = 74, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaMetadataInit/dictionary-member/artwork/1705911ae329572316fc31cf", .name = "artwork", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"artwork\",\"static\":false,\"special\":[],\"type\":\"sequence<MediaImage>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/MediaImage", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaImage", .name = "MediaImage", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "mediasession.idl", .source_line = 76, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaMetadataInit/dictionary-member/chapterInfo/a014008d7d18a3f2df19f001", .name = "chapterInfo", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"chapterInfo\",\"static\":false,\"special\":[],\"type\":\"sequence<ChapterInformationInit>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/ChapterInformationInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "ChapterInformationInit", .name = "ChapterInformationInit", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "mediasession.idl", .source_line = 77, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaMetadataInit/dictionary-member/title/510bceda07b4fed00d59dae3", .name = "title", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"title\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "mediasession.idl", .source_line = 73, .structural_status = .integrated }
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
