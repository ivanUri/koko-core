// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:353
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCRtpCapabilities",
    .name = "RTCRtpCapabilities",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 353,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCRtpCapabilities/dictionary-member/codecs/a9e731b3a3d2398c3d15d946", .name = "codecs", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"codecs\",\"static\":false,\"special\":[],\"type\":\"sequence<RTCRtpCodec>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/RTCRtpCodec", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCRtpCodec", .name = "RTCRtpCodec", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 354, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCRtpCapabilities/dictionary-member/headerExtensions/cead362c895ca4362b07197f", .name = "headerExtensions", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"headerExtensions\",\"static\":false,\"special\":[],\"type\":\"sequence<RTCRtpHeaderExtensionCapability>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/RTCRtpHeaderExtensionCapability", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCRtpHeaderExtensionCapability", .name = "RTCRtpHeaderExtensionCapability", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 355, .structural_status = .integrated }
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
