// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: filter-effects.idl:173
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGFEDistantLightElement",
    .name = "SVGFEDistantLightElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "filter-effects.idl",
    .source_line = 173,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "SVGElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SVGFEDistantLightElement/attribute/azimuth/f96a5d24b9c3100ca9368c3a", .name = "azimuth", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"azimuth\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedNumber", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedNumber", .name = "SVGAnimatedNumber", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 174, .structural_status = .integrated },
        structural.Member{ .id = "SVGFEDistantLightElement/attribute/elevation/c779c741f78b3def63cb3166", .name = "elevation", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"elevation\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedNumber", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedNumber", .name = "SVGAnimatedNumber", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 175, .structural_status = .integrated }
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
