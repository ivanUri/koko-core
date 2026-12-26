// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webauthn.idl:228
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/enum/AttestationConveyancePreference",
    .name = "AttestationConveyancePreference",
    .kind = .@"enum",
    .specification = "OTHER",
    .source_file = "webauthn.idl",
    .source_line = 228,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{ "none", "indirect", "direct", "enterprise" },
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
