// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:284
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AudioDataInit",
    .name = "AudioDataInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 284,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AudioDataInit/dictionary-member/data/0a0aefb5e60282c9eb003100", .name = "data", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"AllowSharedBufferSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/AllowSharedBufferSource", .kind = .typedef, .native_kind = .typedef, .idl = "AllowSharedBufferSource", .name = "AllowSharedBufferSource", .nullable = false, .target = &.{ .id = "union/98c298e75d2f0163d06c13d6", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 290, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioDataInit/dictionary-member/format/4c7ae3049340a929fd38cd01", .name = "format", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"format\",\"static\":false,\"special\":[],\"type\":\"AudioSampleFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/AudioSampleFormat", .kind = .enum, .native_kind = .enum, .idl = "AudioSampleFormat", .name = "AudioSampleFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 285, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioDataInit/dictionary-member/numberOfChannels/909e5dfb3aceb23ea6300159", .name = "numberOfChannels", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"numberOfChannels\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 288, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioDataInit/dictionary-member/numberOfFrames/d6ea9d84419d2964e00ff0e6", .name = "numberOfFrames", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"numberOfFrames\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 287, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioDataInit/dictionary-member/sampleRate/71515b9d4996434b71ec2db6", .name = "sampleRate", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sampleRate\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 286, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioDataInit/dictionary-member/timestamp/76a6b941595186b1f0250dff", .name = "timestamp", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"timestamp\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "external/[EnforceRange]long long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]long long", .name = "[EnforceRange]long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 289, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioDataInit/dictionary-member/transfer/becf35786b4bc5454c651b8f", .name = "transfer", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"transfer\",\"static\":false,\"special\":[],\"type\":\"sequence<ArrayBuffer>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "webcodecs.idl", .source_line = 291, .structural_status = .integrated }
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
