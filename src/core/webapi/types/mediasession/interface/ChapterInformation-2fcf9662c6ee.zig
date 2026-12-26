// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediasession.idl:81
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ChapterInformation",
    .name = "ChapterInformation",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "mediasession.idl",
    .source_line = 81,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ChapterInformation/attribute/artwork/9246dd03cadd707379e81e57", .name = "artwork", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"artwork\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<MediaImage>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/MediaImage", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaImage", .name = "MediaImage", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediasession.idl", .source_line = 84, .structural_status = .integrated },
        structural.Member{ .id = "ChapterInformation/attribute/startTime/b96aa813249125b1c0e4bf77", .name = "startTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"startTime\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediasession.idl", .source_line = 83, .structural_status = .integrated },
        structural.Member{ .id = "ChapterInformation/attribute/title/ef68f0916563152b148e9020", .name = "title", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"title\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediasession.idl", .source_line = 82, .structural_status = .integrated }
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
