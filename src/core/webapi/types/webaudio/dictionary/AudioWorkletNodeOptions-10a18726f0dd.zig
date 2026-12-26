// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:640
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AudioWorkletNodeOptions",
    .name = "AudioWorkletNodeOptions",
    .kind = .dictionary,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 640,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "AudioNodeOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AudioWorkletNodeOptions/dictionary-member/numberOfInputs/e2524d23c40f2692d2becb2d", .name = "numberOfInputs", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"numberOfInputs\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1", .source_file = "webaudio.idl", .source_line = 641, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioWorkletNodeOptions/dictionary-member/numberOfOutputs/09dd8fdddd8ff09d64aaf1dd", .name = "numberOfOutputs", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"numberOfOutputs\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1", .source_file = "webaudio.idl", .source_line = 642, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioWorkletNodeOptions/dictionary-member/outputChannelCount/5ea36ab2b267792ae9e80991", .name = "outputChannelCount", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"outputChannelCount\",\"static\":false,\"special\":[],\"type\":\"sequence<unsigned long>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 643, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioWorkletNodeOptions/dictionary-member/parameterData/6e7afbbf8e1d2328ec312518", .name = "parameterData", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"parameterData\",\"static\":false,\"special\":[],\"type\":\"record<DOMString,double>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/record", .kind = .generic, .native_kind = .record, .idl = "record", .name = "record", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 644, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioWorkletNodeOptions/dictionary-member/processorOptions/6d53af052730c8b0e0ca7c21", .name = "processorOptions", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"processorOptions\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 645, .structural_status = .integrated }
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
