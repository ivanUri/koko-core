// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-smart-card.idl:118
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/callback/SmartCardTransactionCallback",
    .name = "SmartCardTransactionCallback",
    .kind = .callback,
    .specification = "OTHER",
    .source_file = "web-smart-card.idl",
    .source_line = 118,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{.{ .id = "webref/enum/SmartCardDisposition", .kind = .@"enum", .native_kind = .@"enum", .idl = "SmartCardDisposition", .name = "SmartCardDisposition", .nullable = true }} },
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
    .kind = .callback,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
