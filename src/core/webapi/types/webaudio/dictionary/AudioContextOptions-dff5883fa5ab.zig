// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:99
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AudioContextOptions",
    .name = "AudioContextOptions",
    .kind = .dictionary,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 99,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AudioContextOptions/dictionary-member/sampleRate/71515b9d4996434b71ec2db6", .name = "sampleRate", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sampleRate\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 101, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioContextOptions/operation/anonymous/07b5595974f27a2cf0af35aa", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(AudioContextRenderSizeCategory or unsigned long)renderSizeHint=\",\"returnType\":\"(AudioContextRenderSizeCategory or unsigned long)renderSizeHint=\",\"arguments\":[{\"type\":\"AudioContextRenderSizeCategory or unsigned\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(AudioContextRenderSizeCategory or unsigned long)renderSizeHint=", .kind = .external, .native_kind = .reference, .idl = "(AudioContextRenderSizeCategory or unsigned long)renderSizeHint=", .name = "(AudioContextRenderSizeCategory or unsigned long)renderSizeHint=", .nullable = false }, .return_type = .{ .id = "external/(AudioContextRenderSizeCategory or unsigned long)renderSizeHint=", .kind = .external, .native_kind = .reference, .idl = "(AudioContextRenderSizeCategory or unsigned long)renderSizeHint=", .name = "(AudioContextRenderSizeCategory or unsigned long)renderSizeHint=", .nullable = false }, .arguments = &.{ .{ .name = "long", .type = .{ .id = "external/AudioContextRenderSizeCategory or unsigned", .kind = .external, .native_kind = .reference, .idl = "AudioContextRenderSizeCategory or unsigned", .name = "AudioContextRenderSizeCategory or unsigned", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webaudio.idl", .source_line = 103, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioContextOptions/operation/anonymous/d75304f661f580e3262cc0bb", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(DOMString or AudioSinkOptions)\",\"returnType\":\"(DOMString or AudioSinkOptions)\",\"arguments\":[{\"type\":\"DOMString or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "union/f724346fe26a34a4bd2e5ea9", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .{ .id = "webref/dictionary/AudioSinkOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "AudioSinkOptions", .name = "AudioSinkOptions", .nullable = false } } }, .return_type = .{ .id = "union/3ab0d9c8b01f00e176ab8e4f", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .{ .id = "webref/dictionary/AudioSinkOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "AudioSinkOptions", .name = "AudioSinkOptions", .nullable = false } } }, .arguments = &.{ .{ .name = "AudioSinkOptions", .type = .{ .id = "external/DOMString or", .kind = .external, .native_kind = .reference, .idl = "DOMString or", .name = "DOMString or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webaudio.idl", .source_line = 102, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AudioContextOptions/operation/anonymous/dc516debcec33831d3c4c04c", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(AudioContextLatencyCategory or double)latencyHint=\",\"returnType\":\"(AudioContextLatencyCategory or double)latencyHint=\",\"arguments\":[{\"type\":\"AudioContextLatencyCategory or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(AudioContextLatencyCategory or double)latencyHint=", .kind = .external, .native_kind = .reference, .idl = "(AudioContextLatencyCategory or double)latencyHint=", .name = "(AudioContextLatencyCategory or double)latencyHint=", .nullable = false }, .return_type = .{ .id = "external/(AudioContextLatencyCategory or double)latencyHint=", .kind = .external, .native_kind = .reference, .idl = "(AudioContextLatencyCategory or double)latencyHint=", .name = "(AudioContextLatencyCategory or double)latencyHint=", .nullable = false }, .arguments = &.{ .{ .name = "double", .type = .{ .id = "external/AudioContextLatencyCategory or", .kind = .external, .native_kind = .reference, .idl = "AudioContextLatencyCategory or", .name = "AudioContextLatencyCategory or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webaudio.idl", .source_line = 100, .structural_status = .integrated }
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
