// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:25
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGGraphicsElement",
    .name = "SVGGraphicsElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 25,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "SVGElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SVGGraphicsElement/attribute/requiredExtensions/d8fad80d5ea170c729b5b028", .name = "requiredExtensions", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"requiredExtensions\",\"static\":false,\"special\":[],\"type\":\"SVGStringList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGStringList", .kind = .interface, .native_kind = .reference, .idl = "SVGStringList", .name = "SVGStringList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 192, .structural_status = .integrated },
        structural.Member{ .id = "SVGGraphicsElement/attribute/systemLanguage/679bea6f3e538cc4d41d74e0", .name = "systemLanguage", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"systemLanguage\",\"static\":false,\"special\":[],\"type\":\"SVGStringList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGStringList", .kind = .interface, .native_kind = .reference, .idl = "SVGStringList", .name = "SVGStringList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 193, .structural_status = .integrated },
        structural.Member{ .id = "SVGGraphicsElement/attribute/transform/05bf2a5452f392172482af63", .name = "transform", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"transform\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedTransformList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedTransformList", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedTransformList", .name = "SVGAnimatedTransformList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "SVGGraphicsElement/operation/getBBox/73a8c11b6edd39f29596f151", .name = "getBBox", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getBBox\",\"static\":false,\"special\":[],\"type\":\"SVGRect\",\"returnType\":\"SVGRect\",\"arguments\":[{\"type\":\"SVGBoundingBoxOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/SVGRect", .kind = .external, .native_kind = .reference, .idl = "SVGRect", .name = "SVGRect", .nullable = false }, .return_type = .{ .id = "external/SVGRect", .kind = .external, .native_kind = .reference, .idl = "SVGRect", .name = "SVGRect", .nullable = false }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/SVGBoundingBoxOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "SVGBoundingBoxOptions", .name = "SVGBoundingBoxOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "SVG.idl", .source_line = 28, .structural_status = .integrated },
        structural.Member{ .id = "SVGGraphicsElement/operation/getCTM/3c8f91b7b099307591c07e14", .name = "getCTM", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getCTM\",\"static\":false,\"special\":[],\"type\":\"SVGMatrix?\",\"returnType\":\"SVGMatrix?\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/SVGMatrix", .kind = .external, .native_kind = .reference, .idl = "SVGMatrix", .name = "SVGMatrix", .nullable = true }, .return_type = .{ .id = "external/SVGMatrix", .kind = .external, .native_kind = .reference, .idl = "SVGMatrix", .name = "SVGMatrix", .nullable = true }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "SVGGraphicsElement/operation/getScreenCTM/234f0423de6ed0261ad9bcbd", .name = "getScreenCTM", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getScreenCTM\",\"static\":false,\"special\":[],\"type\":\"SVGMatrix?\",\"returnType\":\"SVGMatrix?\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/SVGMatrix", .kind = .external, .native_kind = .reference, .idl = "SVGMatrix", .name = "SVGMatrix", .nullable = true }, .return_type = .{ .id = "external/SVGMatrix", .kind = .external, .native_kind = .reference, .idl = "SVGMatrix", .name = "SVGMatrix", .nullable = true }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 30, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/element/svg/Graphics.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
