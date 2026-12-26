// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:469
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/MediaStreamAudioSourceNode",
    .name = "MediaStreamAudioSourceNode",
    .kind = .interface,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 469,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "AudioNode",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "MediaStreamAudioSourceNode/attribute/mediaStream/3bc3cbba512125c78b13a7a5", .name = "mediaStream", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"mediaStream\",\"static\":false,\"special\":[],\"type\":\"MediaStream\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MediaStream", .kind = .interface, .native_kind = .reference, .idl = "MediaStream", .name = "MediaStream", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 471, .structural_status = .integrated },
        structural.Member{ .id = "MediaStreamAudioSourceNode/constructor/constructor/0a242ff0e4865a63ffdc5b36", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"AudioContext\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"MediaStreamAudioSourceOptions\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "context", .type = .{ .id = "webref/interface/AudioContext", .kind = .interface, .native_kind = .reference, .idl = "AudioContext", .name = "AudioContext", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/MediaStreamAudioSourceOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaStreamAudioSourceOptions", .name = "MediaStreamAudioSourceOptions", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webaudio.idl", .source_line = 470, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
