// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: DOM-Style.idl:258
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/DOMImplementationCSS",
    .name = "DOMImplementationCSS",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "DOM-Style.idl",
    .source_line = 258,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "DOMImplementation",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "DOMImplementationCSS/operation/raises/302c6474e27ab299245c026d", .name = "raises", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"raises\",\"static\":false,\"special\":[],\"type\":\"CSSStyleSheet createCSSStyleSheet(in DOMString title,in DOMString media)\",\"returnType\":\"CSSStyleSheet createCSSStyleSheet(in DOMString title,in DOMString media)\",\"arguments\":[{\"type\":\"dom : :\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/CSSStyleSheet createCSSStyleSheet(in DOMString title,in DOMString media)", .kind = .external, .native_kind = .reference, .idl = "CSSStyleSheet createCSSStyleSheet(in DOMString title,in DOMString media)", .name = "CSSStyleSheet createCSSStyleSheet(in DOMString title,in DOMString media)", .nullable = false }, .return_type = .{ .id = "external/CSSStyleSheet createCSSStyleSheet(in DOMString title,in DOMString media)", .kind = .external, .native_kind = .reference, .idl = "CSSStyleSheet createCSSStyleSheet(in DOMString title,in DOMString media)", .name = "CSSStyleSheet createCSSStyleSheet(in DOMString title,in DOMString media)", .nullable = false }, .arguments = &.{ .{ .name = "DOMException", .type = .{ .id = "external/dom : :", .kind = .external, .native_kind = .reference, .idl = "dom : :", .name = "dom : :", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 1311, .structural_status = .integrated },
        structural.Member{ .id = "DOMImplementationCSS/operation/raises/30d36a2c867f6cdeeb8f4728", .name = "raises", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"raises\",\"static\":false,\"special\":[],\"type\":\"CSSStyleSheet createCSSStyleSheet(in DOMString title,in DOMString media)\",\"returnType\":\"CSSStyleSheet createCSSStyleSheet(in DOMString title,in DOMString media)\",\"arguments\":[{\"type\":\"\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/CSSStyleSheet createCSSStyleSheet(in DOMString title,in DOMString media)", .kind = .external, .native_kind = .reference, .idl = "CSSStyleSheet createCSSStyleSheet(in DOMString title,in DOMString media)", .name = "CSSStyleSheet createCSSStyleSheet(in DOMString title,in DOMString media)", .nullable = false }, .return_type = .{ .id = "external/CSSStyleSheet createCSSStyleSheet(in DOMString title,in DOMString media)", .kind = .external, .native_kind = .reference, .idl = "CSSStyleSheet createCSSStyleSheet(in DOMString title,in DOMString media)", .name = "CSSStyleSheet createCSSStyleSheet(in DOMString title,in DOMString media)", .nullable = false }, .arguments = &.{ .{ .name = "DOMException", .type = .{ .kind = .none }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 259, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
