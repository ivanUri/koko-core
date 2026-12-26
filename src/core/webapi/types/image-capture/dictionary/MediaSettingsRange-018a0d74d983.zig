// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: image-capture.idl:32
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MediaSettingsRange",
    .name = "MediaSettingsRange",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "image-capture.idl",
    .source_line = 32,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MediaSettingsRange/dictionary-member/max/062845eb48fb7528c208305b", .name = "max", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"max\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "image-capture.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaSettingsRange/dictionary-member/min/05ecfb440713974a3bfe9b3e", .name = "min", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"min\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "image-capture.idl", .source_line = 34, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaSettingsRange/dictionary-member/step/34530aeacf9191827bd3775a", .name = "step", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"step\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "image-capture.idl", .source_line = 35, .structural_status = .integrated }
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
