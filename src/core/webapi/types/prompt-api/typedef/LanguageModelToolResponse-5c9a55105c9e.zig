// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: prompt-api.idl:215
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/LanguageModelToolResponse",
    .name = "LanguageModelToolResponse",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "prompt-api.idl",
    .source_line = 215,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/99eeb716819a496e98a32448", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/LanguageModelToolSuccess", .kind = .interface, .native_kind = .reference, .idl = "LanguageModelToolSuccess", .name = "LanguageModelToolSuccess", .nullable = false }, .{ .id = "webref/interface/LanguageModelToolError", .kind = .interface, .native_kind = .reference, .idl = "LanguageModelToolError", .name = "LanguageModelToolError", .nullable = false } } },
    .values = &.{},
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .typedef,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
