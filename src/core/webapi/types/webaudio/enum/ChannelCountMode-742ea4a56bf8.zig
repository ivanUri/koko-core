// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:194
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/enum/ChannelCountMode",
    .name = "ChannelCountMode",
    .kind = .@"enum",
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 194,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{ "max", "clamped-max", "explicit" },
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
