// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:314
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AudioProcessingEventInit",
    .name = "AudioProcessingEventInit",
    .kind = .dictionary,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 314,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AudioProcessingEventInit/dictionary-member/inputBuffer/e9e362d73c77e842bd3a4549", .name = "inputBuffer", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"inputBuffer\",\"static\":false,\"special\":[],\"type\":\"AudioBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/AudioBuffer", .kind = .interface, .native_kind = .reference, .idl = "AudioBuffer", .name = "AudioBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 316, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioProcessingEventInit/dictionary-member/outputBuffer/1c46ee6e86de72e19f81220b", .name = "outputBuffer", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"outputBuffer\",\"static\":false,\"special\":[],\"type\":\"AudioBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/AudioBuffer", .kind = .interface, .native_kind = .reference, .idl = "AudioBuffer", .name = "AudioBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 317, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioProcessingEventInit/dictionary-member/playbackTime/8caab11c34c159494e58dbe5", .name = "playbackTime", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"playbackTime\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 315, .structural_status = .integrated }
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
