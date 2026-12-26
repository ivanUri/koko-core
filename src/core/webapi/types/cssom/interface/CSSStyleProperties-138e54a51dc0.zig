// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cssom.idl:162
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSStyleProperties",
    .name = "CSSStyleProperties",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "cssom.idl",
    .source_line = 162,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "CSSStyleDeclaration",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "CSSStyleProperties/attribute/cssFloat/0e75715f18620a66cb06a1eb", .name = "cssFloat", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"cssFloat\",\"static\":false,\"special\":[],\"type\":\"[LegacyNullToEmptyString]CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/[LegacyNullToEmptyString]CSSOMString", .kind = .external, .native_kind = .reference, .idl = "[LegacyNullToEmptyString]CSSOMString", .name = "[LegacyNullToEmptyString]CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cssom.idl", .source_line = 163, .structural_status = .integrated }},
    .owner = "src/core/webapi/modules/css/CSSStyleProperties.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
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
