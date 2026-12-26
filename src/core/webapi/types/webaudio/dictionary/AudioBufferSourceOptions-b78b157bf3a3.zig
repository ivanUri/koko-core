// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:277
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AudioBufferSourceOptions",
    .name = "AudioBufferSourceOptions",
    .kind = .dictionary,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 277,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AudioBufferSourceOptions/dictionary-member/buffer/6b581235b7dd61d6ee3fa395", .name = "buffer", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"buffer\",\"static\":false,\"special\":[],\"type\":\"AudioBuffer?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AudioBuffer", .kind = .interface, .native_kind = .reference, .idl = "AudioBuffer", .name = "AudioBuffer", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 278, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioBufferSourceOptions/dictionary-member/detune/493353127162c123ccc05f99", .name = "detune", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"detune\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webaudio.idl", .source_line = 279, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioBufferSourceOptions/dictionary-member/loop/5dee69c23a6bca4f4769b075", .name = "loop", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"loop\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webaudio.idl", .source_line = 280, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioBufferSourceOptions/dictionary-member/loopEnd/d275de557d5fb5e779c26dbe", .name = "loopEnd", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"loopEnd\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webaudio.idl", .source_line = 281, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioBufferSourceOptions/dictionary-member/loopStart/b0437a75f1658c11165bc448", .name = "loopStart", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"loopStart\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webaudio.idl", .source_line = 282, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioBufferSourceOptions/dictionary-member/playbackRate/22c3922f8bb0c73181ff09c3", .name = "playbackRate", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"playbackRate\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1", .source_file = "webaudio.idl", .source_line = 283, .structural_status = .integrated }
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
