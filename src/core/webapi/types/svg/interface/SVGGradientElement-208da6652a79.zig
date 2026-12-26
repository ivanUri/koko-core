// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:538
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGGradientElement",
    .name = "SVGGradientElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 538,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "SVGElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SVGGradientElement/attribute/gradientTransform/954857a2cf4a82c13bc5f307", .name = "gradientTransform", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"gradientTransform\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedTransformList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedTransformList", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedTransformList", .name = "SVGAnimatedTransformList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 547, .structural_status = .integrated },
        structural.Member{ .id = "SVGGradientElement/attribute/gradientUnits/e81fb3275fdc37441850645e", .name = "gradientUnits", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"gradientUnits\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedEnumeration\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedEnumeration", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedEnumeration", .name = "SVGAnimatedEnumeration", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 546, .structural_status = .integrated },
        structural.Member{ .id = "SVGGradientElement/attribute/href/5c5e538a90495ceb2e8e72a5", .name = "href", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"href\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedString", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedString", .name = "SVGAnimatedString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 200, .structural_status = .integrated },
        structural.Member{ .id = "SVGGradientElement/attribute/spreadMethod/67ec6485e67519066f4a5040", .name = "spreadMethod", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"spreadMethod\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedEnumeration\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedEnumeration", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedEnumeration", .name = "SVGAnimatedEnumeration", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 548, .structural_status = .integrated },
        structural.Member{ .id = "SVGGradientElement/constant/SVG_SPREADMETHOD_PAD/e4e506d3c1b38f41fef553de", .name = "SVG_SPREADMETHOD_PAD", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"SVG_SPREADMETHOD_PAD\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 542, .structural_status = .integrated },
        structural.Member{ .id = "SVGGradientElement/constant/SVG_SPREADMETHOD_REFLECT/df9639edc06e4402bf1693e2", .name = "SVG_SPREADMETHOD_REFLECT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"SVG_SPREADMETHOD_REFLECT\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 543, .structural_status = .integrated },
        structural.Member{ .id = "SVGGradientElement/constant/SVG_SPREADMETHOD_REPEAT/b8b9fc17b917f96f618ee634", .name = "SVG_SPREADMETHOD_REPEAT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"SVG_SPREADMETHOD_REPEAT\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 544, .structural_status = .integrated },
        structural.Member{ .id = "SVGGradientElement/constant/SVG_SPREADMETHOD_UNKNOWN/580d08db716c384568e5d2f5", .name = "SVG_SPREADMETHOD_UNKNOWN", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"SVG_SPREADMETHOD_UNKNOWN\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 541, .structural_status = .integrated }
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
