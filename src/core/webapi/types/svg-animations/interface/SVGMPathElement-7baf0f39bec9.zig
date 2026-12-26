// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: svg-animations.idl:49
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGMPathElement",
    .name = "SVGMPathElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "svg-animations.idl",
    .source_line = 49,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "SVGElement",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "SVGMPathElement/attribute/href/5c5e538a90495ceb2e8e72a5", .name = "href", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"href\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedString", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedString", .name = "SVGAnimatedString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 200, .structural_status = .integrated }},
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
