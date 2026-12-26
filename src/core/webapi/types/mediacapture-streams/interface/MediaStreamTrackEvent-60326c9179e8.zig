// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-streams.idl:146
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/MediaStreamTrackEvent",
    .name = "MediaStreamTrackEvent",
    .kind = .interface,
    .specification = "STREAMS",
    .source_file = "mediacapture-streams.idl",
    .source_line = 146,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "MediaStreamTrackEvent/attribute/track/7d572f04ccf29ed9617e639a", .name = "track", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"track\",\"static\":false,\"special\":[],\"type\":\"MediaStreamTrack\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MediaStreamTrack", .kind = .interface, .native_kind = .reference, .idl = "MediaStreamTrack", .name = "MediaStreamTrack", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-streams.idl", .source_line = 148, .structural_status = .integrated },
        structural.Member{ .id = "MediaStreamTrackEvent/constructor/constructor/b1d7ea612fb6493dd8500d2b", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"MediaStreamTrackEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/MediaStreamTrackEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaStreamTrackEventInit", .name = "MediaStreamTrackEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "mediacapture-streams.idl", .source_line = 147, .structural_status = .integrated }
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
