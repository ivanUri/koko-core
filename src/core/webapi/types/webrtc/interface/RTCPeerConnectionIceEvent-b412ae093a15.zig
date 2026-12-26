// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:223
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RTCPeerConnectionIceEvent",
    .name = "RTCPeerConnectionIceEvent",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 223,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "RTCPeerConnectionIceEvent/attribute/candidate/a947d8597e4e5d9f5a8b7bcc", .name = "candidate", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"candidate\",\"static\":false,\"special\":[],\"type\":\"RTCIceCandidate?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/RTCIceCandidate", .kind = .interface, .native_kind = .reference, .idl = "RTCIceCandidate", .name = "RTCIceCandidate", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 225, .structural_status = .integrated },
        structural.Member{ .id = "RTCPeerConnectionIceEvent/attribute/url/069e7d79c88ceee88df76015", .name = "url", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"url\",\"static\":false,\"special\":[],\"type\":\"USVString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 226, .structural_status = .integrated },
        structural.Member{ .id = "RTCPeerConnectionIceEvent/constructor/constructor/be73c737f5768353231888bc", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"RTCPeerConnectionIceEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/RTCPeerConnectionIceEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCPeerConnectionIceEventInit", .name = "RTCPeerConnectionIceEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webrtc.idl", .source_line = 224, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/webrtc/rtc_bindings.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
