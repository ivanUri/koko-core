// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/RTCDataChannelEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "RTCDataChannelEvent";
pub const definition_id = "webref/interface/RTCDataChannelEvent";
pub const owner = "src/core/webapi/modules/event/data/RTCDataChannelEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "RTCDataChannelEvent/attribute/channel/6de7faed7920d1807283436c", .name = "channel", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"channel\",\"static\":false,\"special\":[],\"type\":\"RTCDataChannel\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/RTCDataChannel", .kind = .interface, .native_kind = .reference, .idl = "RTCDataChannel", .name = "RTCDataChannel", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webrtc.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "RTCDataChannelEvent/constructor/constructor/d9a8699de0f36207e55d62da", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"RTCDataChannelEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/RTCDataChannelEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCDataChannelEventInit", .name = "RTCDataChannelEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/webrtc.json", .source_line = 0, .structural_status = .typed },
};
