// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/webrtc/rtc_bindings.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "RTCSessionDescription";
pub const definition_id = "webref/interface/RTCSessionDescription";
pub const missing_members = &.{
    structural.Member{ .id = "RTCSessionDescription/attribute/sdp/389368f41b8db97f16079f1d", .name = "sdp", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"sdp\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "DOMString" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webrtc.idl", .source_line = 150, .structural_status = .integrated },
    structural.Member{ .id = "RTCSessionDescription/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"RTCSdpType\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "RTCSdpType" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webrtc.idl", .source_line = 149, .structural_status = .integrated },
    structural.Member{ .id = "RTCSessionDescription/constructor/constructor/17d2b0e8858b89929e551ad4", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"RTCSessionDescriptionInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webrtc.idl", .source_line = 148, .structural_status = .integrated },
    structural.Member{ .id = "RTCSessionDescription/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"RTCSessionDescriptionInit\",\"returnType\":\"RTCSessionDescriptionInit\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "RTCSessionDescriptionInit" }, .return_type = .{ .kind = .unknown, .idl = "RTCSessionDescriptionInit" }, .source_file = "webrtc.idl", .source_line = 151, .structural_status = .integrated },
};
