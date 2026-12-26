// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:305
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCRtpParameters",
    .name = "RTCRtpParameters",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 305,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/RTCRtpParameters/dictionary-member/codecs/a9e731b3a3d2398c3d15d946", .name = "codecs", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"codecs\",\"static\":false,\"special\":[],\"type\":\"sequence<RTCRtpCodecParameters>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCRtpCodecParameters", .name = "RTCRtpCodecParameters", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 308, .structural_status = .integrated },
        .{ .id = "dictionary/RTCRtpParameters/dictionary-member/headerExtensions/cead362c895ca4362b07197f", .name = "headerExtensions", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"headerExtensions\",\"static\":false,\"special\":[],\"type\":\"sequence<RTCRtpHeaderExtensionParameters>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCRtpHeaderExtensionParameters", .name = "RTCRtpHeaderExtensionParameters", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 306, .structural_status = .integrated },
        .{ .id = "dictionary/RTCRtpParameters/dictionary-member/rtcp/9960359702b887d9e814fd06", .name = "rtcp", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rtcp\",\"static\":false,\"special\":[],\"type\":\"RTCRtcpParameters\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCRtcpParameters", .name = "RTCRtcpParameters", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 307, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
