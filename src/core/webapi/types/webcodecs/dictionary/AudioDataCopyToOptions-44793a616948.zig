// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:294
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AudioDataCopyToOptions",
    .name = "AudioDataCopyToOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 294,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AudioDataCopyToOptions/dictionary-member/format/4c7ae3049340a929fd38cd01", .name = "format", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"format\",\"static\":false,\"special\":[],\"type\":\"AudioSampleFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/AudioSampleFormat", .kind = .enum, .native_kind = .enum, .idl = "AudioSampleFormat", .name = "AudioSampleFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 298, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioDataCopyToOptions/dictionary-member/frameCount/9cc505d232fd71b7490f81ac", .name = "frameCount", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"frameCount\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 297, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioDataCopyToOptions/dictionary-member/frameOffset/06fcf29ad5160bcd59442ac9", .name = "frameOffset", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"frameOffset\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webcodecs.idl", .source_line = 296, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioDataCopyToOptions/dictionary-member/planeIndex/0e7c75fb8e63d258501c0745", .name = "planeIndex", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"planeIndex\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 295, .structural_status = .integrated }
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
