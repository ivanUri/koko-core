// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:132
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/OfflineAudioContextOptions",
    .name = "OfflineAudioContextOptions",
    .kind = .dictionary,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 132,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/OfflineAudioContextOptions/dictionary-member/length/4a776683b7c5d03734db0c1d", .name = "length", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "webaudio.idl", .source_line = 134, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/OfflineAudioContextOptions/dictionary-member/numberOfChannels/909e5dfb3aceb23ea6300159", .name = "numberOfChannels", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"numberOfChannels\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1", .source_file = "webaudio.idl", .source_line = 133, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/OfflineAudioContextOptions/dictionary-member/sampleRate/71515b9d4996434b71ec2db6", .name = "sampleRate", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sampleRate\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 135, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/OfflineAudioContextOptions/operation/anonymous/07b5595974f27a2cf0af35aa", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(AudioContextRenderSizeCategory or unsigned long)renderSizeHint=\",\"returnType\":\"(AudioContextRenderSizeCategory or unsigned long)renderSizeHint=\",\"arguments\":[{\"type\":\"AudioContextRenderSizeCategory or unsigned\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(AudioContextRenderSizeCategory or unsigned long)renderSizeHint=", .kind = .external, .native_kind = .reference, .idl = "(AudioContextRenderSizeCategory or unsigned long)renderSizeHint=", .name = "(AudioContextRenderSizeCategory or unsigned long)renderSizeHint=", .nullable = false }, .return_type = .{ .id = "external/(AudioContextRenderSizeCategory or unsigned long)renderSizeHint=", .kind = .external, .native_kind = .reference, .idl = "(AudioContextRenderSizeCategory or unsigned long)renderSizeHint=", .name = "(AudioContextRenderSizeCategory or unsigned long)renderSizeHint=", .nullable = false }, .arguments = &.{ .{ .name = "long", .type = .{ .id = "external/AudioContextRenderSizeCategory or unsigned", .kind = .external, .native_kind = .reference, .idl = "AudioContextRenderSizeCategory or unsigned", .name = "AudioContextRenderSizeCategory or unsigned", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webaudio.idl", .source_line = 136, .structural_status = .integrated }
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
