// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: json-ld-api.idl:41
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RdfDataset",
    .name = "RdfDataset",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "json-ld-api.idl",
    .source_line = 41,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "JsonLd" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "RdfDataset/attribute/defaultGraph/f26ef7bd3f88cf9190147405", .name = "defaultGraph", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"defaultGraph\",\"static\":false,\"special\":[],\"type\":\"RdfGraph\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "RdfGraph", .name = "RdfGraph", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "json-ld-api.idl", .source_line = 43, .structural_status = .integrated },
        .{ .id = "RdfDataset/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "json-ld-api.idl", .source_line = 42, .structural_status = .integrated },
        .{ .id = "RdfDataset/iterable/anonymous/6ec87e18cdf70949d18b7f22", .name = "", .kind = .iterable, .signature = "{\"kind\":\"iterable\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"USVString?,RdfGraph\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .external, .native_kind = .reference, .idl = "USVString?,RdfGraph", .name = "USVString?,RdfGraph", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "json-ld-api.idl", .source_line = 45, .structural_status = .integrated },
        .{ .id = "RdfDataset/operation/add/791073299125de76a6257458", .name = "add", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"add\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"RdfGraph\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "graphName", .type = .{ .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "graph", .type = .{ .kind = .interface, .native_kind = .reference, .idl = "RdfGraph", .name = "RdfGraph", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "json-ld-api.idl", .source_line = 44, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
