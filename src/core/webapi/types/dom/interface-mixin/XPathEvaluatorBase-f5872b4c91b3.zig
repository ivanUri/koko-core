// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:651
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/XPathEvaluatorBase",
    .name = "XPathEvaluatorBase",
    .kind = .interface_mixin,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 651,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "interface-mixin/XPathEvaluatorBase/operation/createExpression/abaad6e422e5cf5e786a6308", .name = "createExpression", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"createExpression\",\"static\":false,\"special\":[],\"type\":\"XPathExpression\",\"returnType\":\"XPathExpression\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"XPathNSResolver?\",\"optional\":true,\"variadic\":false,\"default\":\"null\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XPathExpression", .kind = .interface, .native_kind = .reference, .idl = "XPathExpression", .name = "XPathExpression", .nullable = false }, .return_type = .{ .id = "webref/interface/XPathExpression", .kind = .interface, .native_kind = .reference, .idl = "XPathExpression", .name = "XPathExpression", .nullable = false }, .arguments = &.{ .{ .name = "expression", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "resolver", .type = .{ .id = "webref/callback-interface/XPathNSResolver", .kind = .callback_interface, .native_kind = .callback, .idl = "XPathNSResolver", .name = "XPathNSResolver", .nullable = true }, .optional = true, .variadic = false, .default_value = "null", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "dom.idl", .source_line = 652, .structural_status = .integrated }, structural.Member{ .id = "interface-mixin/XPathEvaluatorBase/operation/createNSResolver/d3ccbbcd91810e3eb7062c30", .name = "createNSResolver", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"createNSResolver\",\"static\":false,\"special\":[],\"type\":\"Node\",\"returnType\":\"Node\",\"arguments\":[{\"type\":\"Node\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .return_type = .{ .id = "webref/typedef/Node", .kind = .typedef, .native_kind = .typedef, .idl = "Node", .name = "Node", .nullable = false, .target = &.{ .id = "external/dom : : Node", .kind = .external, .native_kind = .reference, .idl = "dom : : Node", .name = "dom : : Node", .nullable = false } }, .arguments = &.{.{ .name = "nodeResolver", .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }}, .default_value = "", .source_file = "dom.idl", .source_line = 653, .structural_status = .integrated }, structural.Member{ .id = "interface-mixin/XPathEvaluatorBase/operation/evaluate/a6d1d4cf29c47fe693f54c70", .name = "evaluate", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"evaluate\",\"static\":false,\"special\":[],\"type\":\"XPathResult\",\"returnType\":\"XPathResult\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"Node\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"XPathNSResolver?\",\"optional\":true,\"variadic\":false,\"default\":\"null\",\"extendedAttributes\":[]},{\"type\":\"unsigned short\",\"optional\":true,\"variadic\":false,\"default\":\"0\",\"extendedAttributes\":[]},{\"type\":\"XPathResult?\",\"optional\":true,\"variadic\":false,\"default\":\"null\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XPathResult", .kind = .interface, .native_kind = .reference, .idl = "XPathResult", .name = "XPathResult", .nullable = false }, .return_type = .{ .id = "webref/interface/XPathResult", .kind = .interface, .native_kind = .reference, .idl = "XPathResult", .name = "XPathResult", .nullable = false }, .arguments = &.{ .{ .name = "expression", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "contextNode", .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "resolver", .type = .{ .id = "webref/callback-interface/XPathNSResolver", .kind = .callback_interface, .native_kind = .callback, .idl = "XPathNSResolver", .name = "XPathNSResolver", .nullable = true }, .optional = true, .variadic = false, .default_value = "null", .extended_attributes_json = "[]" }, .{ .name = "type", .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .optional = true, .variadic = false, .default_value = "0", .extended_attributes_json = "[]" }, .{ .name = "result", .type = .{ .id = "webref/interface/XPathResult", .kind = .interface, .native_kind = .reference, .idl = "XPathResult", .name = "XPathResult", .nullable = true }, .optional = true, .variadic = false, .default_value = "null", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "dom.idl", .source_line = 655, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface_mixin,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
