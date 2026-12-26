// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:746
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/TrackEvent",
    .name = "TrackEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 746,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "TrackEvent/attribute/track/7d572f04ccf29ed9617e639a", .name = "track", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"track\",\"static\":false,\"special\":[],\"type\":\"(VideoTrack or AudioTrack or TextTrack)?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "union/ae3520ce850e74b305b22318", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = true, .children = &.{ .{ .id = "webref/interface/VideoTrack", .kind = .interface, .native_kind = .reference, .idl = "VideoTrack", .name = "VideoTrack", .nullable = false }, .{ .id = "webref/interface/AudioTrack", .kind = .interface, .native_kind = .reference, .idl = "AudioTrack", .name = "AudioTrack", .nullable = false }, .{ .id = "webref/interface/TextTrack", .kind = .interface, .native_kind = .reference, .idl = "TextTrack", .name = "TextTrack", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 749, .structural_status = .integrated }, structural.Member{ .id = "TrackEvent/constructor/constructor/a09959dbc5c36ef3f0bc742a", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"TrackEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/TrackEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "TrackEventInit", .name = "TrackEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 747, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
