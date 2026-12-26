// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:301
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/enum/AudioSampleFormat",
    .name = "AudioSampleFormat",
    .kind = .@"enum",
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 301,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{ "u8", "s16", "s32", "f32", "u8-planar", "s16-planar", "s32-planar", "f32-planar" },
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
