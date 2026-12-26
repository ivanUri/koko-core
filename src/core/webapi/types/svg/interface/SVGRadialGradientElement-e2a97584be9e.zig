// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:561
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGRadialGradientElement",
    .name = "SVGRadialGradientElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 561,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "SVGGradientElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SVGRadialGradientElement/attribute/cx/7247dbb8bc4e42b588ed7718", .name = "cx", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"cx\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 562, .structural_status = .integrated },
        structural.Member{ .id = "SVGRadialGradientElement/attribute/cy/853e574872b1cbcfe4ef67df", .name = "cy", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"cy\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 563, .structural_status = .integrated },
        structural.Member{ .id = "SVGRadialGradientElement/attribute/fr/a4482c95af80da7a73768be3", .name = "fr", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"fr\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 567, .structural_status = .integrated },
        structural.Member{ .id = "SVGRadialGradientElement/attribute/fx/28105c6c689ac7f7a21e217b", .name = "fx", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"fx\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 565, .structural_status = .integrated },
        structural.Member{ .id = "SVGRadialGradientElement/attribute/fy/446c3b283d83a3ce933b2a1f", .name = "fy", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"fy\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 566, .structural_status = .integrated },
        structural.Member{ .id = "SVGRadialGradientElement/attribute/r/afb76f71c2867e4e8f0791f3", .name = "r", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"r\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 564, .structural_status = .integrated }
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
