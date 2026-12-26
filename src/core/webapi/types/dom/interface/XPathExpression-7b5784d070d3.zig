// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:642
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XPathExpression",
    .name = "XPathExpression",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 642,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "XPathExpression/operation/evaluate/a391dd6149fb32b1b74f5fd3", .name = "evaluate", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"evaluate\",\"static\":false,\"special\":[],\"type\":\"XPathResult\",\"returnType\":\"XPathResult\",\"arguments\":[{\"type\":\"Node\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"unsigned short\",\"optional\":true,\"variadic\":false,\"default\":\"0\",\"extendedAttributes\":[]},{\"type\":\"XPathResult?\",\"optional\":true,\"variadic\":false,\"default\":\"null\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XPathResult", .kind = .interface, .native_kind = .reference, .idl = "XPathResult", .name = "XPathResult", .nullable = false }, .return_type = .{ .id = "webref/interface/XPathResult", .kind = .interface, .native_kind = .reference, .idl = "XPathResult", .name = "XPathResult", .nullable = false }, .arguments = &.{ .{ .name = "contextNode", .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "type", .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .optional = true, .variadic = false, .default_value = "0", .extended_attributes_json = "[]" }, .{ .name = "result", .type = .{ .id = "webref/interface/XPathResult", .kind = .interface, .native_kind = .reference, .idl = "XPathResult", .name = "XPathResult", .nullable = true }, .optional = true, .variadic = false, .default_value = "null", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "dom.idl", .source_line = 644, .structural_status = .integrated }},
    .owner = "src/core/webapi/modules/dom/XPathExpression.zig",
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
