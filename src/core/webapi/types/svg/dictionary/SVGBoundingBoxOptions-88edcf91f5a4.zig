// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:17
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SVGBoundingBoxOptions",
    .name = "SVGBoundingBoxOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 17,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SVGBoundingBoxOptions/dictionary-member/clipped/baa6b4a866d65842bf6b27fc", .name = "clipped", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"clipped\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "SVG.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SVGBoundingBoxOptions/dictionary-member/fill/648e4bb806fbab675db8cdeb", .name = "fill", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"fill\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "true", .source_file = "SVG.idl", .source_line = 18, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SVGBoundingBoxOptions/dictionary-member/markers/50b667ced0f715fbab4c091e", .name = "markers", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"markers\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "SVG.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SVGBoundingBoxOptions/dictionary-member/stroke/cbb192e3d2bbdd5d4ae92f14", .name = "stroke", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"stroke\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "SVG.idl", .source_line = 19, .structural_status = .integrated }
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
