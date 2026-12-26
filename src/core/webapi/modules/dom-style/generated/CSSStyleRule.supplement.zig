// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/css/CSSStyleRule.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "CSSStyleRule";
pub const definition_id = "webref/interface/CSSStyleRule";
pub const owner = "src/core/webapi/modules/css/CSSStyleRule.zig";
pub const missing_members = &.{
    structural.Member{ .id = "CSSStyleRule/attribute/styleMap/45e15ac990e7121e47e646db", .name = "styleMap", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"styleMap\",\"static\":false,\"special\":[],\"type\":\"StylePropertyMap\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/StylePropertyMap", .kind = .interface, .native_kind = .reference, .idl = "StylePropertyMap", .name = "StylePropertyMap", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 35, .structural_status = .typed },
};

pub const unverified_members = &.{
    structural.Member{ .id = "CSSStyleRule/attribute/selectorText/fe391863a1ca2d468ff4c9f0", .name = "selectorText", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"selectorText\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 85, .structural_status = .typed },
    structural.Member{ .id = "CSSStyleRule/attribute/style/609e76a8f73d53de4f472fe1", .name = "style", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"style\",\"static\":false,\"special\":[],\"type\":\"CSSStyleDeclaration\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSStyleDeclaration", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleDeclaration", .name = "CSSStyleDeclaration", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 88, .structural_status = .typed },
};
