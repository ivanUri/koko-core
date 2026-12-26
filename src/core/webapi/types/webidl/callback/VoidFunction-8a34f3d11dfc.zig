// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webidl.idl:62
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/callback/VoidFunction",
    .name = "VoidFunction",
    .kind = .callback,
    .specification = "OTHER",
    .source_file = "webidl.idl",
    .source_line = 62,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false },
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
