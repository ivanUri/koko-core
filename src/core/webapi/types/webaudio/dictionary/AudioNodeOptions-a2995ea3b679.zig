// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:205
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AudioNodeOptions",
    .name = "AudioNodeOptions",
    .kind = .dictionary,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 205,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AudioNodeOptions/dictionary-member/channelCount/2aec2e00344c4ec76fd2f7d2", .name = "channelCount", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"channelCount\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 206, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioNodeOptions/dictionary-member/channelCountMode/72aa4c0a84b98b3eb79c67a5", .name = "channelCountMode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"channelCountMode\",\"static\":false,\"special\":[],\"type\":\"ChannelCountMode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ChannelCountMode", .kind = .enum, .native_kind = .enum, .idl = "ChannelCountMode", .name = "ChannelCountMode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 207, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioNodeOptions/dictionary-member/channelInterpretation/520640e0989ca1b08f674f55", .name = "channelInterpretation", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"channelInterpretation\",\"static\":false,\"special\":[],\"type\":\"ChannelInterpretation\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ChannelInterpretation", .kind = .enum, .native_kind = .enum, .idl = "ChannelInterpretation", .name = "ChannelInterpretation", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 208, .structural_status = .integrated }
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
