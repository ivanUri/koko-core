// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediasession.idl:63
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/MediaMetadata",
    .name = "MediaMetadata",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "mediasession.idl",
    .source_line = 63,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "MediaMetadata/attribute/album/98ab874a4ae12de4d12334bc", .name = "album", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"album\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediasession.idl", .source_line = 67, .structural_status = .integrated },
        structural.Member{ .id = "MediaMetadata/attribute/artist/455e6901574bf9584ba3e5c4", .name = "artist", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"artist\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediasession.idl", .source_line = 66, .structural_status = .integrated },
        structural.Member{ .id = "MediaMetadata/attribute/artwork/9246dd03cadd707379e81e57", .name = "artwork", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"artwork\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<object>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediasession.idl", .source_line = 68, .structural_status = .integrated },
        structural.Member{ .id = "MediaMetadata/attribute/chapterInfo/295dbce3198de4d4a0ad6a5f", .name = "chapterInfo", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"chapterInfo\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<ChapterInformation>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/ChapterInformation", .kind = .interface, .native_kind = .reference, .idl = "ChapterInformation", .name = "ChapterInformation", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediasession.idl", .source_line = 69, .structural_status = .integrated },
        structural.Member{ .id = "MediaMetadata/attribute/title/ef68f0916563152b148e9020", .name = "title", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"title\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediasession.idl", .source_line = 65, .structural_status = .integrated },
        structural.Member{ .id = "MediaMetadata/constructor/constructor/2398dff3822c0c4f239929e5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"MediaMetadataInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "init", .type = .{ .id = "webref/dictionary/MediaMetadataInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaMetadataInit", .name = "MediaMetadataInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "mediasession.idl", .source_line = 64, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
