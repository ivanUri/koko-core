// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/MediaStreamTrackEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "MediaStreamTrackEvent";
pub const definition_id = "webref/interface/MediaStreamTrackEvent";
pub const owner = "src/core/webapi/modules/event/data/MediaStreamTrackEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "MediaStreamTrackEvent/attribute/track/7d572f04ccf29ed9617e639a", .name = "track", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"track\",\"static\":false,\"special\":[],\"type\":\"MediaStreamTrack\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MediaStreamTrack", .kind = .interface, .native_kind = .reference, .idl = "MediaStreamTrack", .name = "MediaStreamTrack", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/mediacapture-streams.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "MediaStreamTrackEvent/constructor/constructor/b1d7ea612fb6493dd8500d2b", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"MediaStreamTrackEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/MediaStreamTrackEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaStreamTrackEventInit", .name = "MediaStreamTrackEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/mediacapture-streams.json", .source_line = 0, .structural_status = .typed },
};
