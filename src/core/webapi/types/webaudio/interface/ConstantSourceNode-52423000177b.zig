// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:371
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ConstantSourceNode",
    .name = "ConstantSourceNode",
    .kind = .interface,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 371,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "AudioScheduledSourceNode",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "ConstantSourceNode/attribute/offset/23761040cf6bf8d5dae5e2cc", .name = "offset", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"offset\",\"static\":false,\"special\":[],\"type\":\"AudioParam\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "AudioParam", .name = "AudioParam", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 373, .structural_status = .integrated },
        .{ .id = "ConstantSourceNode/constructor/constructor/744f466eed1dbfa303d8f5a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"BaseAudioContext\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"ConstantSourceOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "context", .type = .{ .kind = .interface, .native_kind = .reference, .idl = "BaseAudioContext", .name = "BaseAudioContext", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "ConstantSourceOptions", .name = "ConstantSourceOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webaudio.idl", .source_line = 372, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
