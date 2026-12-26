// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-regions.idl:10
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/NamedFlowMap",
    .name = "NamedFlowMap",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-regions.idl",
    .source_line = 10,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "NamedFlowMap/maplike/anonymous/e03a6be1254ef3344c724e7f", .name = "maplike", .kind = .maplike, .signature = "{\"kind\":\"maplike\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"CSSOMString,NamedFlow\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString,NamedFlow", .kind = .external, .native_kind = .reference, .idl = "CSSOMString,NamedFlow", .name = "CSSOMString,NamedFlow", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-regions.idl", .source_line = 11, .structural_status = .integrated }},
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
