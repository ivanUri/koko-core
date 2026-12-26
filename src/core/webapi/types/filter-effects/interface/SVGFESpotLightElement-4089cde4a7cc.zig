// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: filter-effects.idl:186
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGFESpotLightElement",
    .name = "SVGFESpotLightElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "filter-effects.idl",
    .source_line = 186,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "SVGElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SVGFESpotLightElement/attribute/limitingConeAngle/8f00108f05befe0b402403e6", .name = "limitingConeAngle", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"limitingConeAngle\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedNumber", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedNumber", .name = "SVGAnimatedNumber", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 194, .structural_status = .integrated },
        structural.Member{ .id = "SVGFESpotLightElement/attribute/pointsAtX/04eea9fa5389d348c98f0c04", .name = "pointsAtX", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"pointsAtX\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedNumber", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedNumber", .name = "SVGAnimatedNumber", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 190, .structural_status = .integrated },
        structural.Member{ .id = "SVGFESpotLightElement/attribute/pointsAtY/b37186b96977c643ced9b7c5", .name = "pointsAtY", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"pointsAtY\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedNumber", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedNumber", .name = "SVGAnimatedNumber", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 191, .structural_status = .integrated },
        structural.Member{ .id = "SVGFESpotLightElement/attribute/pointsAtZ/239dc36d1893e8c76b8a1bda", .name = "pointsAtZ", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"pointsAtZ\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedNumber", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedNumber", .name = "SVGAnimatedNumber", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 192, .structural_status = .integrated },
        structural.Member{ .id = "SVGFESpotLightElement/attribute/specularExponent/a6ad2e7cc34a0f54bb985a40", .name = "specularExponent", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"specularExponent\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedNumber", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedNumber", .name = "SVGAnimatedNumber", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 193, .structural_status = .integrated },
        structural.Member{ .id = "SVGFESpotLightElement/attribute/x/4f0906128504dcce26d56686", .name = "x", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"x\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedNumber", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedNumber", .name = "SVGAnimatedNumber", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 187, .structural_status = .integrated },
        structural.Member{ .id = "SVGFESpotLightElement/attribute/y/d2b31fdba5014c81b0b6219a", .name = "y", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"y\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedNumber", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedNumber", .name = "SVGAnimatedNumber", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 188, .structural_status = .integrated },
        structural.Member{ .id = "SVGFESpotLightElement/attribute/z/e08aa58aa19195640187e1e4", .name = "z", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"z\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedNumber", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedNumber", .name = "SVGAnimatedNumber", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 189, .structural_status = .integrated }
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
