// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:482
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCTrackEventInit",
    .name = "RTCTrackEventInit",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 482,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCTrackEventInit/dictionary-member/receiver/7dbb937e206129833b2c41ce", .name = "receiver", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"receiver\",\"static\":false,\"special\":[],\"type\":\"RTCRtpReceiver\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/RTCRtpReceiver", .kind = .interface, .native_kind = .reference, .idl = "RTCRtpReceiver", .name = "RTCRtpReceiver", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 483, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCTrackEventInit/dictionary-member/streams/4e1b737b2209641455f386fd", .name = "streams", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"streams\",\"static\":false,\"special\":[],\"type\":\"sequence<MediaStream>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/MediaStream", .kind = .interface, .native_kind = .reference, .idl = "MediaStream", .name = "MediaStream", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "webrtc.idl", .source_line = 485, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCTrackEventInit/dictionary-member/track/8e1fd960a4254982ccdaeca2", .name = "track", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"track\",\"static\":false,\"special\":[],\"type\":\"MediaStreamTrack\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/MediaStreamTrack", .kind = .interface, .native_kind = .reference, .idl = "MediaStreamTrack", .name = "MediaStreamTrack", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 484, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCTrackEventInit/dictionary-member/transceiver/3fe2548f95151502a25ae3f5", .name = "transceiver", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"transceiver\",\"static\":false,\"special\":[],\"type\":\"RTCRtpTransceiver\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/RTCRtpTransceiver", .kind = .interface, .native_kind = .reference, .idl = "RTCRtpTransceiver", .name = "RTCRtpTransceiver", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 486, .structural_status = .integrated }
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
