// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:453
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/MediaElementAudioSourceNode",
    .name = "MediaElementAudioSourceNode",
    .kind = .interface,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 453,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "AudioNode",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "MediaElementAudioSourceNode/attribute/mediaElement/c3f76727a67b4dbdd1956f1d", .name = "mediaElement", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"mediaElement\",\"static\":false,\"special\":[],\"type\":\"HTMLMediaElement\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/HTMLMediaElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLMediaElement", .name = "HTMLMediaElement", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 455, .structural_status = .integrated },
        structural.Member{ .id = "MediaElementAudioSourceNode/constructor/constructor/667a3f707e8c76cf19e5df1c", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"AudioContext\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"MediaElementAudioSourceOptions\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "context", .type = .{ .id = "webref/interface/AudioContext", .kind = .interface, .native_kind = .reference, .idl = "AudioContext", .name = "AudioContext", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/MediaElementAudioSourceOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaElementAudioSourceOptions", .name = "MediaElementAudioSourceOptions", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webaudio.idl", .source_line = 454, .structural_status = .integrated }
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
