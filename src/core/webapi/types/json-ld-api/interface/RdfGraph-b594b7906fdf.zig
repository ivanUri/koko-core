// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: json-ld-api.idl:49
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RdfGraph",
    .name = "RdfGraph",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "json-ld-api.idl",
    .source_line = 49,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "JsonLd" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "RdfGraph/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "json-ld-api.idl", .source_line = 50, .structural_status = .integrated },
        .{ .id = "RdfGraph/iterable/anonymous/6ec87e18cdf70949d18b7f22", .name = "", .kind = .iterable, .signature = "{\"kind\":\"iterable\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"RdfTriple\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "RdfTriple", .name = "RdfTriple", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "json-ld-api.idl", .source_line = 52, .structural_status = .integrated },
        .{ .id = "RdfGraph/operation/add/c9063e3bb3dabe6b5d18a498", .name = "add", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"add\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"RdfTriple\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "triple", .type = .{ .kind = .interface, .native_kind = .reference, .idl = "RdfTriple", .name = "RdfTriple", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "json-ld-api.idl", .source_line = 51, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
