// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:278
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCRtpTransceiverInit",
    .name = "RTCRtpTransceiverInit",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 278,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCRtpTransceiverInit/dictionary-member/direction/7929003a94b1a446a783feb7", .name = "direction", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"direction\",\"static\":false,\"special\":[],\"type\":\"RTCRtpTransceiverDirection\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/RTCRtpTransceiverDirection", .kind = .enum, .native_kind = .enum, .idl = "RTCRtpTransceiverDirection", .name = "RTCRtpTransceiverDirection", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"sendrecv\"", .source_file = "webrtc.idl", .source_line = 279, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCRtpTransceiverInit/dictionary-member/sendEncodings/b17000befacb1723cb26e63c", .name = "sendEncodings", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sendEncodings\",\"static\":false,\"special\":[],\"type\":\"sequence<RTCRtpEncodingParameters>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/RTCRtpEncodingParameters", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCRtpEncodingParameters", .name = "RTCRtpEncodingParameters", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "webrtc.idl", .source_line = 281, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCRtpTransceiverInit/dictionary-member/streams/4e1b737b2209641455f386fd", .name = "streams", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"streams\",\"static\":false,\"special\":[],\"type\":\"sequence<MediaStream>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/MediaStream", .kind = .interface, .native_kind = .reference, .idl = "MediaStream", .name = "MediaStream", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "webrtc.idl", .source_line = 280, .structural_status = .integrated }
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
