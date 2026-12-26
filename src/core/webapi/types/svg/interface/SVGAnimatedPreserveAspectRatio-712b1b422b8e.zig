// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:365
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGAnimatedPreserveAspectRatio",
    .name = "SVGAnimatedPreserveAspectRatio",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 365,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SVGAnimatedPreserveAspectRatio/attribute/animVal/de26b1fc6d7d8014d417ecdf", .name = "animVal", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"animVal\",\"static\":false,\"special\":[],\"type\":\"SVGPreserveAspectRatio\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGPreserveAspectRatio", .kind = .interface, .native_kind = .reference, .idl = "SVGPreserveAspectRatio", .name = "SVGPreserveAspectRatio", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 367, .structural_status = .integrated },
        structural.Member{ .id = "SVGAnimatedPreserveAspectRatio/attribute/baseVal/073498491974c3518faff8b5", .name = "baseVal", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"baseVal\",\"static\":false,\"special\":[],\"type\":\"SVGPreserveAspectRatio\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGPreserveAspectRatio", .kind = .interface, .native_kind = .reference, .idl = "SVGPreserveAspectRatio", .name = "SVGPreserveAspectRatio", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 366, .structural_status = .integrated }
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
