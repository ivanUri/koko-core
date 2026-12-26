// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:408
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/DynamicsCompressorNode",
    .name = "DynamicsCompressorNode",
    .kind = .interface,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 408,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "AudioNode",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "DynamicsCompressorNode/attribute/attack/56ca9be94387d83a0ea87882", .name = "attack", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"attack\",\"static\":false,\"special\":[],\"type\":\"AudioParam\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AudioParam", .kind = .interface, .native_kind = .reference, .idl = "AudioParam", .name = "AudioParam", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 415, .structural_status = .integrated },
        structural.Member{ .id = "DynamicsCompressorNode/attribute/knee/c245bff34d5f5854061265db", .name = "knee", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"knee\",\"static\":false,\"special\":[],\"type\":\"AudioParam\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AudioParam", .kind = .interface, .native_kind = .reference, .idl = "AudioParam", .name = "AudioParam", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 412, .structural_status = .integrated },
        structural.Member{ .id = "DynamicsCompressorNode/attribute/makeupGain/61cb5f3ec64e06bd5d423406", .name = "makeupGain", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"makeupGain\",\"static\":false,\"special\":[],\"type\":\"AudioParam\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AudioParam", .kind = .interface, .native_kind = .reference, .idl = "AudioParam", .name = "AudioParam", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 417, .structural_status = .integrated },
        structural.Member{ .id = "DynamicsCompressorNode/attribute/ratio/112e6079c9375827a4b46100", .name = "ratio", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ratio\",\"static\":false,\"special\":[],\"type\":\"AudioParam\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AudioParam", .kind = .interface, .native_kind = .reference, .idl = "AudioParam", .name = "AudioParam", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 413, .structural_status = .integrated },
        structural.Member{ .id = "DynamicsCompressorNode/attribute/reduction/54a976ba31562836d48bab37", .name = "reduction", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"reduction\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 414, .structural_status = .integrated },
        structural.Member{ .id = "DynamicsCompressorNode/attribute/release/d37be6fca4883000a41b4b31", .name = "release", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"release\",\"static\":false,\"special\":[],\"type\":\"AudioParam\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AudioParam", .kind = .interface, .native_kind = .reference, .idl = "AudioParam", .name = "AudioParam", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 416, .structural_status = .integrated },
        structural.Member{ .id = "DynamicsCompressorNode/attribute/threshold/ada4831ee2c3feff6f4b8dec", .name = "threshold", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"threshold\",\"static\":false,\"special\":[],\"type\":\"AudioParam\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AudioParam", .kind = .interface, .native_kind = .reference, .idl = "AudioParam", .name = "AudioParam", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 411, .structural_status = .integrated },
        structural.Member{ .id = "DynamicsCompressorNode/constructor/constructor/7d3cbf7e49da178e49013c2c", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"BaseAudioContext\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"DynamicsCompressorOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "context", .type = .{ .id = "webref/interface/BaseAudioContext", .kind = .interface, .native_kind = .reference, .idl = "BaseAudioContext", .name = "BaseAudioContext", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/DynamicsCompressorOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "DynamicsCompressorOptions", .name = "DynamicsCompressorOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webaudio.idl", .source_line = 409, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/audio/audio.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
