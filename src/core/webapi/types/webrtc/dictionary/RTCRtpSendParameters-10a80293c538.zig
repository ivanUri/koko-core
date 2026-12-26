// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:311
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCRtpSendParameters",
    .name = "RTCRtpSendParameters",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 311,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "RTCRtpParameters",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCRtpSendParameters/dictionary-member/degradationPreference/e35f18360787ee843eb844b9", .name = "degradationPreference", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"degradationPreference\",\"static\":false,\"special\":[],\"type\":\"RTCDegradationPreference\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/RTCDegradationPreference", .kind = .enum, .native_kind = .enum, .idl = "RTCDegradationPreference", .name = "RTCDegradationPreference", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mst-content-hint.idl", .source_line = 18, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCRtpSendParameters/dictionary-member/encodings/cd45b00ce7176be61a0f0035", .name = "encodings", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"encodings\",\"static\":false,\"special\":[],\"type\":\"sequence<RTCRtpEncodingParameters>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/RTCRtpEncodingParameters", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCRtpEncodingParameters", .name = "RTCRtpEncodingParameters", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 313, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCRtpSendParameters/dictionary-member/transactionId/d37836e357a0dbd18733db1e", .name = "transactionId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"transactionId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 312, .structural_status = .integrated }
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
