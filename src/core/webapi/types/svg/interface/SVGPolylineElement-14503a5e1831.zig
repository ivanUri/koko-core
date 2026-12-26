// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:421
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGPolylineElement",
    .name = "SVGPolylineElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 421,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "SVGGeometryElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SVGPolylineElement/attribute/animatedPoints/ba0c50f8d44c844bb06362bb", .name = "animatedPoints", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"animatedPoints\",\"static\":false,\"special\":[],\"type\":\"SVGPointList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGPointList", .kind = .interface, .native_kind = .reference, .idl = "SVGPointList", .name = "SVGPointList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 403, .structural_status = .integrated },
        structural.Member{ .id = "SVGPolylineElement/attribute/points/a2090e3ab383f225eb2a5544", .name = "points", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"points\",\"static\":false,\"special\":[],\"type\":\"SVGPointList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGPointList", .kind = .interface, .native_kind = .reference, .idl = "SVGPointList", .name = "SVGPointList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 402, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/element/svg/Polyline.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
