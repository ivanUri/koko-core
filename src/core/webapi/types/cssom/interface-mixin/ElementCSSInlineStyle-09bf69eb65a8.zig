// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cssom.idl:166
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/ElementCSSInlineStyle",
    .name = "ElementCSSInlineStyle",
    .kind = .interface_mixin,
    .specification = "CSSOM",
    .source_file = "cssom.idl",
    .source_line = 166,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "interface-mixin/ElementCSSInlineStyle/attribute/attributeStyleMap/b45b7f582b9858ce54528d63", .name = "attributeStyleMap", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"attributeStyleMap\",\"static\":false,\"special\":[],\"type\":\"StylePropertyMap\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/StylePropertyMap", .kind = .interface, .native_kind = .reference, .idl = "StylePropertyMap", .name = "StylePropertyMap", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 39, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/ElementCSSInlineStyle/attribute/style/609e76a8f73d53de4f472fe1", .name = "style", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"style\",\"static\":false,\"special\":[],\"type\":\"CSSStyleProperties\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSStyleProperties", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleProperties", .name = "CSSStyleProperties", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cssom.idl", .source_line = 167, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface_mixin,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
