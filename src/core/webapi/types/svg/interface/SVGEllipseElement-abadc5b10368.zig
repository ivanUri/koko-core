// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:388
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGEllipseElement",
    .name = "SVGEllipseElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 388,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "SVGGeometryElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SVGEllipseElement/attribute/cx/7247dbb8bc4e42b588ed7718", .name = "cx", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"cx\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 389, .structural_status = .integrated },
        structural.Member{ .id = "SVGEllipseElement/attribute/cy/853e574872b1cbcfe4ef67df", .name = "cy", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"cy\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 390, .structural_status = .integrated },
        structural.Member{ .id = "SVGEllipseElement/attribute/rx/6b31574d8cd3ab854a2e2d34", .name = "rx", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"rx\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 391, .structural_status = .integrated },
        structural.Member{ .id = "SVGEllipseElement/attribute/ry/f853aa9bad620c87657a5a41", .name = "ry", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ry\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 392, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/element/svg/Ellipse.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
