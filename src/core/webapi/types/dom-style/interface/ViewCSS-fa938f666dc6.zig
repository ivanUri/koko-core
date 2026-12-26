// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: DOM-Style.idl:246
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ViewCSS",
    .name = "ViewCSS",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "DOM-Style.idl",
    .source_line = 246,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "views",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "ViewCSS/operation/getComputedStyle/93fcd17edd21ad7c62eff028", .name = "getComputedStyle", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getComputedStyle\",\"static\":false,\"special\":[],\"type\":\"CSSStyleDeclaration\",\"returnType\":\"CSSStyleDeclaration\",\"arguments\":[{\"type\":\"in Element\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"in DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "CSSStyleDeclaration", .name = "CSSStyleDeclaration", .nullable = false }, .return_type = .{ .kind = .interface, .native_kind = .reference, .idl = "CSSStyleDeclaration", .name = "CSSStyleDeclaration", .nullable = false }, .arguments = &.{ .{ .name = "elt", .type = .{ .kind = .external, .native_kind = .reference, .idl = "in Element", .name = "in Element", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "pseudoElt", .type = .{ .kind = .external, .native_kind = .reference, .idl = "in DOMString", .name = "in DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 247, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
