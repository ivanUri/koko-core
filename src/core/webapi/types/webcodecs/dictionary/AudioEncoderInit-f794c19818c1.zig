// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:71
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AudioEncoderInit",
    .name = "AudioEncoderInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 71,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AudioEncoderInit/dictionary-member/error/4ee846e3f378f820c897f6ae", .name = "error", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"error\",\"static\":false,\"special\":[],\"type\":\"WebCodecsErrorCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/callback/WebCodecsErrorCallback", .kind = .callback, .native_kind = .callback, .idl = "WebCodecsErrorCallback", .name = "WebCodecsErrorCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 73, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioEncoderInit/dictionary-member/output/256a0d24d332bc483a96456b", .name = "output", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"output\",\"static\":false,\"special\":[],\"type\":\"EncodedAudioChunkOutputCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/callback/EncodedAudioChunkOutputCallback", .kind = .callback, .native_kind = .callback, .idl = "EncodedAudioChunkOutputCallback", .name = "EncodedAudioChunkOutputCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 72, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
