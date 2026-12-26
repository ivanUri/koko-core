// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:195
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/SVGFitToViewBox",
    .name = "SVGFitToViewBox",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 195,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "interface-mixin/SVGFitToViewBox/attribute/preserveAspectRatio/24b6a241ffc73de11db57111", .name = "preserveAspectRatio", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"preserveAspectRatio\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedPreserveAspectRatio\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedPreserveAspectRatio", .name = "SVGAnimatedPreserveAspectRatio", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 197, .structural_status = .integrated },
        .{ .id = "interface-mixin/SVGFitToViewBox/attribute/viewBox/923d5a176c005af95cfa44cb", .name = "viewBox", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"viewBox\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedRect\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedRect", .name = "SVGAnimatedRect", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 196, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
