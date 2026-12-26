// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-encoded-transform.idl:82
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/enum/SFrameTransformErrorEventType",
    .name = "SFrameTransformErrorEventType",
    .kind = .@"enum",
    .specification = "WEBRTC",
    .source_file = "webrtc-encoded-transform.idl",
    .source_line = 82,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{ "authentication", "keyID", "syntax" },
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
