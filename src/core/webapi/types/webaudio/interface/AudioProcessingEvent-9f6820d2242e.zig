// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:307
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/AudioProcessingEvent",
    .name = "AudioProcessingEvent",
    .kind = .interface,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 307,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "AudioProcessingEvent/attribute/inputBuffer/0c467f3fdd10d82d8a5c86a0", .name = "inputBuffer", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"inputBuffer\",\"static\":false,\"special\":[],\"type\":\"AudioBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AudioBuffer", .kind = .interface, .native_kind = .reference, .idl = "AudioBuffer", .name = "AudioBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 310, .structural_status = .integrated },
        structural.Member{ .id = "AudioProcessingEvent/attribute/outputBuffer/7a3b097feac33a110aac254e", .name = "outputBuffer", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"outputBuffer\",\"static\":false,\"special\":[],\"type\":\"AudioBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AudioBuffer", .kind = .interface, .native_kind = .reference, .idl = "AudioBuffer", .name = "AudioBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 311, .structural_status = .integrated },
        structural.Member{ .id = "AudioProcessingEvent/attribute/playbackTime/17f96259e9d2a84bb112d585", .name = "playbackTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"playbackTime\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 309, .structural_status = .integrated },
        structural.Member{ .id = "AudioProcessingEvent/constructor/constructor/68dc5f97aa4927bdad37feca", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"AudioProcessingEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/AudioProcessingEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "AudioProcessingEventInit", .name = "AudioProcessingEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webaudio.idl", .source_line = 308, .structural_status = .integrated }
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
