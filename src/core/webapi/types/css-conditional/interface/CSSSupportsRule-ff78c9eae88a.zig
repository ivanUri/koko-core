// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-conditional.idl:23
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSSupportsRule",
    .name = "CSSSupportsRule",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-conditional.idl",
    .source_line = 23,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "CSSConditionRule",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "CSSSupportsRule/attribute/matches/2900c7c2e82f73e60b0c23aa", .name = "matches", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"matches\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-conditional.idl", .source_line = 24, .structural_status = .integrated }},
    .owner = "src/core/webapi/modules/css/CSSSupportsRule.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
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
