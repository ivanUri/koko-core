// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: notifications.idl:62
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/enum/NotificationDirection",
    .name = "NotificationDirection",
    .kind = .@"enum",
    .specification = "OTHER",
    .source_file = "notifications.idl",
    .source_line = 62,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{ "auto", "ltr", "rtl" },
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
