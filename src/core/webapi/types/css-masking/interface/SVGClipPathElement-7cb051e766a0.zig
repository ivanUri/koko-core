// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-masking.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGClipPathElement",
    .name = "SVGClipPathElement",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-masking.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "SVGElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "SVGClipPathElement/attribute/clipPathUnits/65a45136e1318af049a03e7d", .name = "clipPathUnits", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"clipPathUnits\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedEnumeration\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedEnumeration", .name = "SVGAnimatedEnumeration", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-masking.idl", .source_line = 8, .structural_status = .integrated },
        .{ .id = "SVGClipPathElement/attribute/transform/05bf2a5452f392172482af63", .name = "transform", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"transform\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedTransformList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedTransformList", .name = "SVGAnimatedTransformList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-masking.idl", .source_line = 9, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
