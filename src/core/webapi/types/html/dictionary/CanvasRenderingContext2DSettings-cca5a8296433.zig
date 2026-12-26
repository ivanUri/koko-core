// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1340
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CanvasRenderingContext2DSettings",
    .name = "CanvasRenderingContext2DSettings",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1340,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/CanvasRenderingContext2DSettings/dictionary-member/alpha/0f5d1af49ef271db40df23a5", .name = "alpha", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"alpha\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "true", .source_file = "html.idl", .source_line = 1341, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CanvasRenderingContext2DSettings/dictionary-member/colorSpace/b3a88146d26fa24fe6ab995f", .name = "colorSpace", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"colorSpace\",\"static\":false,\"special\":[],\"type\":\"PredefinedColorSpace\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/PredefinedColorSpace", .kind = .enum, .native_kind = .enum, .idl = "PredefinedColorSpace", .name = "PredefinedColorSpace", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"srgb\"", .source_file = "html.idl", .source_line = 1343, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CanvasRenderingContext2DSettings/dictionary-member/colorType/1a88dfc23a2aa3d1c98cd68f", .name = "colorType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"colorType\",\"static\":false,\"special\":[],\"type\":\"CanvasColorType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/CanvasColorType", .kind = .enum, .native_kind = .enum, .idl = "CanvasColorType", .name = "CanvasColorType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"unorm8\"", .source_file = "html.idl", .source_line = 1345, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CanvasRenderingContext2DSettings/dictionary-member/desynchronized/71eff4fc302b54afd9b63daa", .name = "desynchronized", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"desynchronized\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "html.idl", .source_line = 1342, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CanvasRenderingContext2DSettings/dictionary-member/toneMapping/ed8b958c62df0c881a28a842", .name = "toneMapping", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"toneMapping\",\"static\":false,\"special\":[],\"type\":\"CanvasToneMapping\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/CanvasToneMapping", .kind = .dictionary, .native_kind = .dictionary, .idl = "CanvasToneMapping", .name = "CanvasToneMapping", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "{ }", .source_file = "html.idl", .source_line = 1344, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CanvasRenderingContext2DSettings/dictionary-member/willReadFrequently/291a834c53239ca10f6c685f", .name = "willReadFrequently", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"willReadFrequently\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "html.idl", .source_line = 1346, .structural_status = .integrated }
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
