// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: remote-playback.idl:26
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/callback/RemotePlaybackAvailabilityCallback",
    .name = "RemotePlaybackAvailabilityCallback",
    .kind = .callback,
    .specification = "OTHER",
    .source_file = "remote-playback.idl",
    .source_line = 26,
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
