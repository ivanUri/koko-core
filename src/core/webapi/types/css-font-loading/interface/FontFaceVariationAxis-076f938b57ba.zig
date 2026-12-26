// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-font-loading.idl:54
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/FontFaceVariationAxis",
    .name = "FontFaceVariationAxis",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-font-loading.idl",
    .source_line = 54,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "FontFaceVariationAxis/attribute/axisTag/06c456096e834b9aa00e63e6", .name = "axisTag", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"axisTag\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-font-loading.idl", .source_line = 56, .structural_status = .integrated },
        structural.Member{ .id = "FontFaceVariationAxis/attribute/defaultValue/070874f16c2beb618d18f670", .name = "defaultValue", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"defaultValue\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-font-loading.idl", .source_line = 59, .structural_status = .integrated },
        structural.Member{ .id = "FontFaceVariationAxis/attribute/maximumValue/43b435d41942abb8053f9c63", .name = "maximumValue", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"maximumValue\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-font-loading.idl", .source_line = 58, .structural_status = .integrated },
        structural.Member{ .id = "FontFaceVariationAxis/attribute/minimumValue/2456c490072087ca5a759cbe", .name = "minimumValue", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"minimumValue\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-font-loading.idl", .source_line = 57, .structural_status = .integrated },
        structural.Member{ .id = "FontFaceVariationAxis/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-font-loading.idl", .source_line = 55, .structural_status = .integrated }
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
