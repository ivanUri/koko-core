// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: netinfo.idl:42
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/Megabit",
    .name = "Megabit",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "netinfo.idl",
    .source_line = 42,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false },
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
