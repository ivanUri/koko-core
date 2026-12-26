// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-encoded-transform.idl:137
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCEncodedAudioFrameMetadata",
    .name = "RTCEncodedAudioFrameMetadata",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-encoded-transform.idl",
    .source_line = 137,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "RTCEncodedFrameMetadata",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCEncodedAudioFrameMetadata/dictionary-member/audioLevel/fac996776d19a386d17077bb", .name = "audioLevel", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"audioLevel\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 139, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCEncodedAudioFrameMetadata/dictionary-member/sequenceNumber/f8414f26deefe3b057bec21c", .name = "sequenceNumber", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sequenceNumber\",\"static\":false,\"special\":[],\"type\":\"short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/short", .kind = .builtin, .native_kind = .i16, .idl = "short", .name = "short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 138, .structural_status = .integrated }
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
