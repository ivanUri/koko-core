// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediasession.idl:87
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ChapterInformationInit",
    .name = "ChapterInformationInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "mediasession.idl",
    .source_line = 87,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ChapterInformationInit/dictionary-member/artwork/1705911ae329572316fc31cf", .name = "artwork", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"artwork\",\"static\":false,\"special\":[],\"type\":\"sequence<MediaImage>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/MediaImage", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaImage", .name = "MediaImage", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "mediasession.idl", .source_line = 90, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ChapterInformationInit/dictionary-member/startTime/a5347637af2cf9d13286d309", .name = "startTime", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"startTime\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "mediasession.idl", .source_line = 89, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ChapterInformationInit/dictionary-member/title/510bceda07b4fed00d59dae3", .name = "title", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"title\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "mediasession.idl", .source_line = 88, .structural_status = .integrated }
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
