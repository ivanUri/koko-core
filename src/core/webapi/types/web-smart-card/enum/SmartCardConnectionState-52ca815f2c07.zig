// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-smart-card.idl:141
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/enum/SmartCardConnectionState",
    .name = "SmartCardConnectionState",
    .kind = .@"enum",
    .specification = "OTHER",
    .source_file = "web-smart-card.idl",
    .source_line = 141,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{ "absent", "present", "swallowed", "powered", "negotiable", "t0", "t1", "raw" },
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
