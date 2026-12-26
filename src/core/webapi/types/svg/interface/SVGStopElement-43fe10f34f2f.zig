// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:570
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGStopElement",
    .name = "SVGStopElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 570,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "SVGElement",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "SVGStopElement/attribute/offset/23761040cf6bf8d5dae5e2cc", .name = "offset", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"offset\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedNumber", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedNumber", .name = "SVGAnimatedNumber", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 571, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
