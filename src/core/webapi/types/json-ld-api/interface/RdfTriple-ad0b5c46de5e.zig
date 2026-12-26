// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: json-ld-api.idl:56
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RdfTriple",
    .name = "RdfTriple",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "json-ld-api.idl",
    .source_line = 56,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "JsonLd" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "RdfTriple/attribute/_object/4cf1a5dc5a85f9ed568071ed", .name = "_object", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"_object\",\"static\":false,\"special\":[],\"type\":\"(USVString or RdfLiteral)\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "union/21813b0d1bdc59387ba2d602", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .{ .id = "webref/interface/RdfLiteral", .kind = .interface, .native_kind = .reference, .idl = "RdfLiteral", .name = "RdfLiteral", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "json-ld-api.idl", .source_line = 60, .structural_status = .integrated },
        structural.Member{ .id = "RdfTriple/attribute/predicate/2044db17f4b328dc5ad2c2ab", .name = "predicate", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"predicate\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "json-ld-api.idl", .source_line = 59, .structural_status = .integrated },
        structural.Member{ .id = "RdfTriple/attribute/subject/10e80a9bcabff737fe3b1b8d", .name = "subject", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"subject\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "json-ld-api.idl", .source_line = 58, .structural_status = .integrated },
        structural.Member{ .id = "RdfTriple/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "json-ld-api.idl", .source_line = 57, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
