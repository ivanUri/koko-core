// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: DOM-Style.idl:252
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/DocumentCSS",
    .name = "DocumentCSS",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "DOM-Style.idl",
    .source_line = 252,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "stylesheets",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "DocumentCSS/operation/getOverrideStyle/74381646ec136cf8824c8847", .name = "getOverrideStyle", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getOverrideStyle\",\"static\":false,\"special\":[],\"type\":\"CSSStyleDeclaration\",\"returnType\":\"CSSStyleDeclaration\",\"arguments\":[{\"type\":\"in Element\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"in DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSStyleDeclaration", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleDeclaration", .name = "CSSStyleDeclaration", .nullable = false }, .return_type = .{ .id = "webref/interface/CSSStyleDeclaration", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleDeclaration", .name = "CSSStyleDeclaration", .nullable = false }, .arguments = &.{ .{ .name = "elt", .type = .{ .id = "external/in Element", .kind = .external, .native_kind = .reference, .idl = "in Element", .name = "in Element", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "pseudoElt", .type = .{ .id = "external/in DOMString", .kind = .external, .native_kind = .reference, .idl = "in DOMString", .name = "in DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 253, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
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
