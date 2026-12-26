// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:24
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RadioNodeList",
    .name = "RadioNodeList",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 24,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "NodeList",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "RadioNodeList/attribute/value/979f5a2a306dc8e8a6b00afa", .name = "value", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"value\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 25, .structural_status = .integrated }},
    .owner = "src/core/webapi/modules/collections/RadioNodeList.zig",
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
