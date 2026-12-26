// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:193
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCLocalIceCandidateInit",
    .name = "RTCLocalIceCandidateInit",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 193,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "RTCIceCandidateInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/RTCLocalIceCandidateInit/dictionary-member/relayProtocol/da3abd2a84459d996437eb50", .name = "relayProtocol", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"relayProtocol\",\"static\":false,\"special\":[],\"type\":\"RTCIceServerTransportProtocol?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/RTCIceServerTransportProtocol", .kind = .@"enum", .native_kind = .@"enum", .idl = "RTCIceServerTransportProtocol", .name = "RTCIceServerTransportProtocol", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "webrtc.idl", .source_line = 194, .structural_status = .integrated }, structural.Member{ .id = "dictionary/RTCLocalIceCandidateInit/dictionary-member/url/4b35051d7e6fe4ac07777372", .name = "url", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"url\",\"static\":false,\"special\":[],\"type\":\"USVString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "webrtc.idl", .source_line = 195, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
