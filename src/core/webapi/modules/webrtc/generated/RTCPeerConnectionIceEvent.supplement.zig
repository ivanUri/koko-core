// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/webrtc/rtc_bindings.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "RTCPeerConnectionIceEvent";
pub const definition_id = "webref/interface/RTCPeerConnectionIceEvent";
pub const missing_members = &.{
    structural.Member{ .id = "RTCPeerConnectionIceEvent/attribute/candidate/a947d8597e4e5d9f5a8b7bcc", .name = "candidate", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"candidate\",\"static\":false,\"special\":[],\"type\":\"RTCIceCandidate?\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "RTCIceCandidate?" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webrtc.idl", .source_line = 225, .structural_status = .integrated },
    structural.Member{ .id = "RTCPeerConnectionIceEvent/attribute/url/069e7d79c88ceee88df76015", .name = "url", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"url\",\"static\":false,\"special\":[],\"type\":\"USVString?\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "USVString?" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webrtc.idl", .source_line = 226, .structural_status = .integrated },
    structural.Member{ .id = "RTCPeerConnectionIceEvent/constructor/constructor/be73c737f5768353231888bc", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"RTCPeerConnectionIceEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webrtc.idl", .source_line = 224, .structural_status = .integrated },
};
