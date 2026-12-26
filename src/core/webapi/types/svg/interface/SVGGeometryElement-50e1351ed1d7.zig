// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:35
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGGeometryElement",
    .name = "SVGGeometryElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 35,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "SVGGraphicsElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SVGGeometryElement/attribute/pathLength/d4c5b4f9700d3782702b4f8d", .name = "pathLength", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"pathLength\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedNumber", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedNumber", .name = "SVGAnimatedNumber", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "SVGGeometryElement/operation/getPointAtLength/a8ae3cdb3bb913ab131cf101", .name = "getPointAtLength", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getPointAtLength\",\"static\":false,\"special\":[],\"type\":\"SVGPoint\",\"returnType\":\"SVGPoint\",\"arguments\":[{\"type\":\"float\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/SVGPoint", .kind = .external, .native_kind = .reference, .idl = "SVGPoint", .name = "SVGPoint", .nullable = false }, .return_type = .{ .id = "external/SVGPoint", .kind = .external, .native_kind = .reference, .idl = "SVGPoint", .name = "SVGPoint", .nullable = false }, .arguments = &.{ .{ .name = "distance", .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "SVG.idl", .source_line = 41, .structural_status = .integrated },
        structural.Member{ .id = "SVGGeometryElement/operation/getTotalLength/359b3521f7e2b0db8af33957", .name = "getTotalLength", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getTotalLength\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":\"float\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "SVGGeometryElement/operation/isPointInFill/239f1bbb3749e7474667c498", .name = "isPointInFill", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"isPointInFill\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":\"boolean\",\"arguments\":[{\"type\":\"DOMPointInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .arguments = &.{ .{ .name = "point", .type = .{ .id = "webref/dictionary/DOMPointInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DOMPointInit", .name = "DOMPointInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "SVG.idl", .source_line = 38, .structural_status = .integrated },
        structural.Member{ .id = "SVGGeometryElement/operation/isPointInStroke/33e2b881d02cab61b12055dd", .name = "isPointInStroke", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"isPointInStroke\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":\"boolean\",\"arguments\":[{\"type\":\"DOMPointInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .arguments = &.{ .{ .name = "point", .type = .{ .id = "webref/dictionary/DOMPointInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DOMPointInit", .name = "DOMPointInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "SVG.idl", .source_line = 39, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/element/svg/Geometry.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
