// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: long-animation-frames.idl:35
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/enum/ScriptWindowAttribution",
    .name = "ScriptWindowAttribution",
    .kind = .@"enum",
    .specification = "OTHER",
    .source_file = "long-animation-frames.idl",
    .source_line = 35,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{ "self", "descendant", "ancestor", "same-page", "other" },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .@"enum",
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
