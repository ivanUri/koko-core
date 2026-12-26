// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-encoded-transform.idl:124
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCEncodedVideoFrameOptions",
    .name = "RTCEncodedVideoFrameOptions",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-encoded-transform.idl",
    .source_line = 124,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/RTCEncodedVideoFrameOptions/dictionary-member/metadata/09da7256d8af07793271098d", .name = "metadata", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"metadata\",\"static\":false,\"special\":[],\"type\":\"RTCEncodedVideoFrameMetadata\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/RTCEncodedVideoFrameMetadata", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCEncodedVideoFrameMetadata", .name = "RTCEncodedVideoFrameMetadata", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 125, .structural_status = .integrated }},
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
