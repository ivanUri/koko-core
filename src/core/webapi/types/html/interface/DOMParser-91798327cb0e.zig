// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2450
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/DOMParser",
    .name = "DOMParser",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2450,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "DOMParser/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2451, .structural_status = .integrated }, structural.Member{ .id = "DOMParser/operation/parseFromString/5738c47f6a7498d121fed1b6", .name = "parseFromString", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"parseFromString\",\"static\":false,\"special\":[],\"type\":\"Document\",\"returnType\":\"Document\",\"arguments\":[{\"type\":\"(TrustedHTML or DOMString)\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"DOMParserSupportedType\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Document", .kind = .interface, .native_kind = .reference, .idl = "Document", .name = "Document", .nullable = false }, .return_type = .{ .id = "webref/interface/Document", .kind = .interface, .native_kind = .reference, .idl = "Document", .name = "Document", .nullable = false }, .arguments = &.{ .{ .name = "string", .type = .{ .id = "union/2240bcd78f2d5536b12af324", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/TrustedHTML", .kind = .interface, .native_kind = .reference, .idl = "TrustedHTML", .name = "TrustedHTML", .nullable = false }, .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "type", .type = .{ .id = "webref/enum/DOMParserSupportedType", .kind = .@"enum", .native_kind = .@"enum", .idl = "DOMParserSupportedType", .name = "DOMParserSupportedType", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 2453, .structural_status = .integrated } },
    .owner = "src/core/webapi/modules/dom/DOMParser.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
