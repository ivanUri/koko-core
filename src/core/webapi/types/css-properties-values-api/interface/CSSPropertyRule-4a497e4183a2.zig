// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-properties-values-api.idl:20
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSPropertyRule",
    .name = "CSSPropertyRule",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-properties-values-api.idl",
    .source_line = 20,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "CSSRule",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "CSSPropertyRule/attribute/inherits/7bec204458578a0e4f5afd6c", .name = "inherits", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"inherits\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-properties-values-api.idl", .source_line = 23, .structural_status = .integrated },
        .{ .id = "CSSPropertyRule/attribute/initialValue/25492aa928dffae0542eb65a", .name = "initialValue", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"initialValue\",\"static\":false,\"special\":[],\"type\":\"CSSOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-properties-values-api.idl", .source_line = 24, .structural_status = .integrated },
        .{ .id = "CSSPropertyRule/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-properties-values-api.idl", .source_line = 21, .structural_status = .integrated },
        .{ .id = "CSSPropertyRule/attribute/syntax/ecf2541d1cc68fb26cca0124", .name = "syntax", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"syntax\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-properties-values-api.idl", .source_line = 22, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
