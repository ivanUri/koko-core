// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:468
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/enum/VideoTransferCharacteristics",
    .name = "VideoTransferCharacteristics",
    .kind = .@"enum",
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 468,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{ "bt709", "smpte170m", "iec61966-2-1", "linear", "pq", "hlg" },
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
