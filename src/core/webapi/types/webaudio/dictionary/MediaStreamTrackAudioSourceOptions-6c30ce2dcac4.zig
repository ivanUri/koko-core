// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:483
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MediaStreamTrackAudioSourceOptions",
    .name = "MediaStreamTrackAudioSourceOptions",
    .kind = .dictionary,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 483,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/MediaStreamTrackAudioSourceOptions/dictionary-member/mediaStreamTrack/b8ed17fe0325492bea5d721e", .name = "mediaStreamTrack", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mediaStreamTrack\",\"static\":false,\"special\":[],\"type\":\"MediaStreamTrack\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/MediaStreamTrack", .kind = .interface, .native_kind = .reference, .idl = "MediaStreamTrack", .name = "MediaStreamTrack", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 484, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
