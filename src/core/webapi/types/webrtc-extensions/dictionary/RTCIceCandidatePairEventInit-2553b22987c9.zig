// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-extensions.idl:50
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCIceCandidatePairEventInit",
    .name = "RTCIceCandidatePairEventInit",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-extensions.idl",
    .source_line = 50,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/RTCIceCandidatePairEventInit/dictionary-member/candidatePair/cf12bd620e25e0c520f1655b", .name = "candidatePair", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"candidatePair\",\"static\":false,\"special\":[],\"type\":\"RTCIceCandidatePair\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/RTCIceCandidatePair", .kind = .interface, .native_kind = .reference, .idl = "RTCIceCandidatePair", .name = "RTCIceCandidatePair", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-extensions.idl", .source_line = 51, .structural_status = .integrated }},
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
