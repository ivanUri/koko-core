// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-mixins.idl:53
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSContentsStatementRule",
    .name = "CSSContentsStatementRule",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-mixins.idl",
    .source_line = 53,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "CSSRule",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{},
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
