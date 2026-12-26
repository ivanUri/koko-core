// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-ice.idl:10
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCIceGatherOptions",
    .name = "RTCIceGatherOptions",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-ice.idl",
    .source_line = 10,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCIceGatherOptions/dictionary-member/gatherPolicy/dcb48403d25aec0e6a2280e1", .name = "gatherPolicy", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"gatherPolicy\",\"static\":false,\"special\":[],\"type\":\"RTCIceTransportPolicy\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/RTCIceTransportPolicy", .kind = .enum, .native_kind = .enum, .idl = "RTCIceTransportPolicy", .name = "RTCIceTransportPolicy", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"all\"", .source_file = "webrtc-ice.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCIceGatherOptions/dictionary-member/iceServers/aa725cb4fe121068a1ce2b9f", .name = "iceServers", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"iceServers\",\"static\":false,\"special\":[],\"type\":\"sequence<RTCIceServer>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/RTCIceServer", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCIceServer", .name = "RTCIceServer", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-ice.idl", .source_line = 12, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
