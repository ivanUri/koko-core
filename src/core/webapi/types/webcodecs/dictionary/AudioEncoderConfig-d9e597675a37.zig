// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:161
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AudioEncoderConfig",
    .name = "AudioEncoderConfig",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 161,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AudioEncoderConfig/dictionary-member/aac/4cc00621ccb2ad49c8a1d0e2", .name = "aac", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"aac\",\"static\":false,\"special\":[],\"type\":\"AacEncoderConfig\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/AacEncoderConfig", .kind = .dictionary, .native_kind = .dictionary, .idl = "AacEncoderConfig", .name = "AacEncoderConfig", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs-aac-codec-registration.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioEncoderConfig/dictionary-member/bitrate/41259f761b27897210411a24", .name = "bitrate", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bitrate\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 165, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioEncoderConfig/dictionary-member/bitrateMode/5e5e4a0725f54d52cc192915", .name = "bitrateMode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bitrateMode\",\"static\":false,\"special\":[],\"type\":\"BitrateMode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/BitrateMode", .kind = .enum, .native_kind = .enum, .idl = "BitrateMode", .name = "BitrateMode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"variable\"", .source_file = "webcodecs.idl", .source_line = 166, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioEncoderConfig/dictionary-member/codec/06e6d1e4516159cb6171dae9", .name = "codec", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"codec\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 162, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioEncoderConfig/dictionary-member/flac/a54d7165a39648190331d137", .name = "flac", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"flac\",\"static\":false,\"special\":[],\"type\":\"FlacEncoderConfig\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/FlacEncoderConfig", .kind = .dictionary, .native_kind = .dictionary, .idl = "FlacEncoderConfig", .name = "FlacEncoderConfig", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs-flac-codec-registration.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioEncoderConfig/dictionary-member/numberOfChannels/909e5dfb3aceb23ea6300159", .name = "numberOfChannels", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"numberOfChannels\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 164, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioEncoderConfig/dictionary-member/opus/61602afc54a9cc9dd5836628", .name = "opus", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"opus\",\"static\":false,\"special\":[],\"type\":\"OpusEncoderConfig\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/OpusEncoderConfig", .kind = .dictionary, .native_kind = .dictionary, .idl = "OpusEncoderConfig", .name = "OpusEncoderConfig", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs-opus-codec-registration.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioEncoderConfig/dictionary-member/sampleRate/71515b9d4996434b71ec2db6", .name = "sampleRate", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sampleRate\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 163, .structural_status = .integrated }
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
