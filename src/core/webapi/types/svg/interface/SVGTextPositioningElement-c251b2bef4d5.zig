// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:452
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGTextPositioningElement",
    .name = "SVGTextPositioningElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 452,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "SVGTextContentElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SVGTextPositioningElement/attribute/dx/5ee8090fbbdcfdd44428e992", .name = "dx", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"dx\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLengthList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLengthList", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLengthList", .name = "SVGAnimatedLengthList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 455, .structural_status = .integrated },
        structural.Member{ .id = "SVGTextPositioningElement/attribute/dy/887b1dc820b37c31765d93f9", .name = "dy", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"dy\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLengthList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLengthList", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLengthList", .name = "SVGAnimatedLengthList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 456, .structural_status = .integrated },
        structural.Member{ .id = "SVGTextPositioningElement/attribute/rotate/79670400baf0fabafde92794", .name = "rotate", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"rotate\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedNumberList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedNumberList", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedNumberList", .name = "SVGAnimatedNumberList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 457, .structural_status = .integrated },
        structural.Member{ .id = "SVGTextPositioningElement/attribute/x/4f0906128504dcce26d56686", .name = "x", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"x\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLengthList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLengthList", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLengthList", .name = "SVGAnimatedLengthList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 453, .structural_status = .integrated },
        structural.Member{ .id = "SVGTextPositioningElement/attribute/y/d2b31fdba5014c81b0b6219a", .name = "y", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"y\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLengthList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLengthList", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLengthList", .name = "SVGAnimatedLengthList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 454, .structural_status = .integrated }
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
