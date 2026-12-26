// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediastream-recording.idl:46
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/enum/RecordingState",
    .name = "RecordingState",
    .kind = .@"enum",
    .specification = "STREAMS",
    .source_file = "mediastream-recording.idl",
    .source_line = 46,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{ "inactive", "recording", "paused" },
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
