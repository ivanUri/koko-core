// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediasession.idl:37
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/enum/MediaSessionEnterPictureInPictureReason",
    .name = "MediaSessionEnterPictureInPictureReason",
    .kind = .@"enum",
    .specification = "OTHER",
    .source_file = "mediasession.idl",
    .source_line = 37,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{ "other", "useraction", "contentoccluded" },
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
