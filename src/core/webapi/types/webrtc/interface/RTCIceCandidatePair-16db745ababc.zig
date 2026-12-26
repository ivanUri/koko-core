// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:441
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RTCIceCandidatePair",
    .name = "RTCIceCandidatePair",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 441,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "RTCIceCandidatePair/attribute/local/bd7ed50b2f3a7f694470a671", .name = "local", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"local\",\"static\":false,\"special\":[],\"type\":\"RTCIceCandidate\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/RTCIceCandidate", .kind = .interface, .native_kind = .reference, .idl = "RTCIceCandidate", .name = "RTCIceCandidate", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 442, .structural_status = .integrated },
        structural.Member{ .id = "RTCIceCandidatePair/attribute/remote/15fb795da0f5c0508e00e3ef", .name = "remote", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"remote\",\"static\":false,\"special\":[],\"type\":\"RTCIceCandidate\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/RTCIceCandidate", .kind = .interface, .native_kind = .reference, .idl = "RTCIceCandidate", .name = "RTCIceCandidate", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 443, .structural_status = .integrated }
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
