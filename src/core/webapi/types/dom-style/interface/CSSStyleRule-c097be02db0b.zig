// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: DOM-Style.idl:84
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSStyleRule",
    .name = "CSSStyleRule",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "DOM-Style.idl",
    .source_line = 84,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "CSSRule",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "CSSStyleRule/attribute/selectorText/fe391863a1ca2d468ff4c9f0", .name = "selectorText", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"selectorText\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 85, .structural_status = .integrated },
        .{ .id = "CSSStyleRule/attribute/style/609e76a8f73d53de4f472fe1", .name = "style", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"style\",\"static\":false,\"special\":[],\"type\":\"CSSStyleDeclaration\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "CSSStyleDeclaration", .name = "CSSStyleDeclaration", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 88, .structural_status = .integrated },
        .{ .id = "CSSStyleRule/attribute/styleMap/45e15ac990e7121e47e646db", .name = "styleMap", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"styleMap\",\"static\":false,\"special\":[],\"type\":\"StylePropertyMap\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "StylePropertyMap", .name = "StylePropertyMap", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 35, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/css/CSSStyleRule.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};
