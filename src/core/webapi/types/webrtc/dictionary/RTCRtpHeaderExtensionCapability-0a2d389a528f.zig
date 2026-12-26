// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:358
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCRtpHeaderExtensionCapability",
    .name = "RTCRtpHeaderExtensionCapability",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 358,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/RTCRtpHeaderExtensionCapability/dictionary-member/direction/7929003a94b1a446a783feb7", .name = "direction", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"direction\",\"static\":false,\"special\":[],\"type\":\"RTCRtpTransceiverDirection\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/RTCRtpTransceiverDirection", .kind = .@"enum", .native_kind = .@"enum", .idl = "RTCRtpTransceiverDirection", .name = "RTCRtpTransceiverDirection", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-extensions.idl", .source_line = 7, .structural_status = .integrated }, structural.Member{ .id = "dictionary/RTCRtpHeaderExtensionCapability/dictionary-member/uri/d18ffdddcd405e27aee8ad60", .name = "uri", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"uri\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 359, .structural_status = .integrated } },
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
