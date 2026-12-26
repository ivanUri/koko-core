// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:395
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGLineElement",
    .name = "SVGLineElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 395,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "SVGGeometryElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SVGLineElement/attribute/x1/cfc2547c3094ab01e1bfc82e", .name = "x1", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"x1\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 396, .structural_status = .integrated },
        structural.Member{ .id = "SVGLineElement/attribute/x2/bb7b026a5c1f9ec4e9047a8d", .name = "x2", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"x2\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 398, .structural_status = .integrated },
        structural.Member{ .id = "SVGLineElement/attribute/y1/fc60397c405d93a0cc89e09e", .name = "y1", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"y1\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 397, .structural_status = .integrated },
        structural.Member{ .id = "SVGLineElement/attribute/y2/abcc9975c2344c686048ddda", .name = "y2", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"y2\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 399, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/element/svg/Line.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
