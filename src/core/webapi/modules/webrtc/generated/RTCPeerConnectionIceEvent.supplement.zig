// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/webrtc/rtc_bindings.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "RTCPeerConnectionIceEvent";
pub const definition_id = "webref/interface/RTCPeerConnectionIceEvent";
pub const owner = "src/core/webapi/modules/webrtc/rtc_bindings.zig";
pub const missing_members = &.{
    structural.Member{ .id = "RTCPeerConnectionIceEvent/attribute/url/069e7d79c88ceee88df76015", .name = "url", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"url\",\"static\":false,\"special\":[],\"type\":\"USVString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webrtc.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "RTCPeerConnectionIceEvent/constructor/constructor/be73c737f5768353231888bc", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"RTCPeerConnectionIceEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/RTCPeerConnectionIceEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCPeerConnectionIceEventInit", .name = "RTCPeerConnectionIceEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/webrtc.json", .source_line = 0, .structural_status = .typed },
};

pub const unverified_members = &.{
    structural.Member{ .id = "RTCPeerConnectionIceEvent/attribute/candidate/a947d8597e4e5d9f5a8b7bcc", .name = "candidate", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"candidate\",\"static\":false,\"special\":[],\"type\":\"RTCIceCandidate?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/RTCIceCandidate", .kind = .interface, .native_kind = .reference, .idl = "RTCIceCandidate", .name = "RTCIceCandidate", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webrtc.json", .source_line = 0, .structural_status = .typed },
};
