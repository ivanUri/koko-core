// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: encrypted-media.idl:96
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/enum/MediaKeyMessageType",
    .name = "MediaKeyMessageType",
    .kind = .@"enum",
    .specification = "OTHER",
    .source_file = "encrypted-media.idl",
    .source_line = 96,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{ "license-request", "license-renewal", "license-release", "individualization-request" },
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
