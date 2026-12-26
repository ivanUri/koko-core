// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:613
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/callback/AudioWorkletProcessorConstructor",
    .name = "AudioWorkletProcessorConstructor",
    .kind = .callback,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 613,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "webref/interface/AudioWorkletProcessor", .kind = .interface, .native_kind = .reference, .idl = "AudioWorkletProcessor", .name = "AudioWorkletProcessor", .nullable = false },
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
