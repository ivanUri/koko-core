// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-smart-card.idl:165
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/enum/SmartCardResponseCode",
    .name = "SmartCardResponseCode",
    .kind = .@"enum",
    .specification = "OTHER",
    .source_file = "web-smart-card.idl",
    .source_line = 165,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{ "no-service", "no-smartcard", "not-ready", "not-transacted", "proto-mismatch", "reader-unavailable", "removed-card", "reset-card", "server-too-busy", "sharing-violation", "system-cancelled", "unknown-reader", "unpowered-card", "unresponsive-card", "unsupported-card", "unsupported-feature" },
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
