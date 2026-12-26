// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:401
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/SVGAnimatedPoints",
    .name = "SVGAnimatedPoints",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 401,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "interface-mixin/SVGAnimatedPoints/attribute/animatedPoints/ba0c50f8d44c844bb06362bb", .name = "animatedPoints", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"animatedPoints\",\"static\":false,\"special\":[],\"type\":\"SVGPointList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGPointList", .kind = .interface, .native_kind = .reference, .idl = "SVGPointList", .name = "SVGPointList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 403, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/SVGAnimatedPoints/attribute/points/a2090e3ab383f225eb2a5544", .name = "points", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"points\",\"static\":false,\"special\":[],\"type\":\"SVGPointList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGPointList", .kind = .interface, .native_kind = .reference, .idl = "SVGPointList", .name = "SVGPointList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 402, .structural_status = .integrated }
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
