// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:496
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/OscillatorNode",
    .name = "OscillatorNode",
    .kind = .interface,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 496,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "AudioScheduledSourceNode",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "OscillatorNode/attribute/detune/0b5ddcfaeac72276cc8f0e14", .name = "detune", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"detune\",\"static\":false,\"special\":[],\"type\":\"AudioParam\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AudioParam", .kind = .interface, .native_kind = .reference, .idl = "AudioParam", .name = "AudioParam", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 500, .structural_status = .integrated },
        structural.Member{ .id = "OscillatorNode/attribute/frequency/e26ca827b08b44cb62398b77", .name = "frequency", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"frequency\",\"static\":false,\"special\":[],\"type\":\"AudioParam\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AudioParam", .kind = .interface, .native_kind = .reference, .idl = "AudioParam", .name = "AudioParam", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 499, .structural_status = .integrated },
        structural.Member{ .id = "OscillatorNode/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"OscillatorType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/OscillatorType", .kind = .enum, .native_kind = .enum, .idl = "OscillatorType", .name = "OscillatorType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 498, .structural_status = .integrated },
        structural.Member{ .id = "OscillatorNode/constructor/constructor/82afb8bf3808d451d50f9157", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"BaseAudioContext\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"OscillatorOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "context", .type = .{ .id = "webref/interface/BaseAudioContext", .kind = .interface, .native_kind = .reference, .idl = "BaseAudioContext", .name = "BaseAudioContext", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/OscillatorOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "OscillatorOptions", .name = "OscillatorOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webaudio.idl", .source_line = 497, .structural_status = .integrated },
        structural.Member{ .id = "OscillatorNode/operation/setPeriodicWave/703bd0fb5b8152f795c88ad4", .name = "setPeriodicWave", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"setPeriodicWave\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"PeriodicWave\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "periodicWave", .type = .{ .id = "webref/interface/PeriodicWave", .kind = .interface, .native_kind = .reference, .idl = "PeriodicWave", .name = "PeriodicWave", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webaudio.idl", .source_line = 501, .structural_status = .integrated }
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
