// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:349
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCRtpCodecParameters",
    .name = "RTCRtpCodecParameters",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 349,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "RTCRtpCodec",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/RTCRtpCodecParameters/dictionary-member/payloadType/8999ba629bc9733cadd34a52", .name = "payloadType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"payloadType\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 350, .structural_status = .integrated }},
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
