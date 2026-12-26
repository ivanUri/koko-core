// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-encoded-transform.idl:97
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SFrameTransformErrorEventInit",
    .name = "SFrameTransformErrorEventInit",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-encoded-transform.idl",
    .source_line = 97,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SFrameTransformErrorEventInit/dictionary-member/errorType/b126be86c1a7f2e58a68f35d", .name = "errorType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"errorType\",\"static\":false,\"special\":[],\"type\":\"SFrameTransformErrorEventType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/SFrameTransformErrorEventType", .kind = .enum, .native_kind = .enum, .idl = "SFrameTransformErrorEventType", .name = "SFrameTransformErrorEventType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 98, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SFrameTransformErrorEventInit/dictionary-member/keyID/10aa7f18b9719d69366752f9", .name = "keyID", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"keyID\",\"static\":false,\"special\":[],\"type\":\"CryptoKeyID?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CryptoKeyID", .kind = .typedef, .native_kind = .typedef, .idl = "CryptoKeyID", .name = "CryptoKeyID", .nullable = true, .target = &.{ .id = "union/e5a7b047392bc11e40359ba9", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 100, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SFrameTransformErrorEventInit/operation/required/f26e6917dbad151d2b9dcf31", .name = "required", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"required\",\"static\":false,\"special\":[],\"type\":\"\",\"returnType\":\"\",\"arguments\":[{\"type\":\"RTCEncodedVideoFrame or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "RTCEncodedAudioFrame", .type = .{ .id = "external/RTCEncodedVideoFrame or", .kind = .external, .native_kind = .reference, .idl = "RTCEncodedVideoFrame or", .name = "RTCEncodedVideoFrame or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 99, .structural_status = .integrated }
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
