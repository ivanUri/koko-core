// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:80
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/EncodedAudioChunkMetadata",
    .name = "EncodedAudioChunkMetadata",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 80,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/EncodedAudioChunkMetadata/dictionary-member/decoderConfig/5bddbc392d7c257f5cd6b7cf", .name = "decoderConfig", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"decoderConfig\",\"static\":false,\"special\":[],\"type\":\"AudioDecoderConfig\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/AudioDecoderConfig", .kind = .dictionary, .native_kind = .dictionary, .idl = "AudioDecoderConfig", .name = "AudioDecoderConfig", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 81, .structural_status = .integrated }},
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
