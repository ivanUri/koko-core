// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-encoded-transform.idl:89
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SFrameTransformErrorEvent",
    .name = "SFrameTransformErrorEvent",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "webrtc-encoded-transform.idl",
    .source_line = 89,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SFrameTransformErrorEvent/attribute/errorType/09c44e03106afff0bff671c0", .name = "errorType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"errorType\",\"static\":false,\"special\":[],\"type\":\"SFrameTransformErrorEventType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/SFrameTransformErrorEventType", .kind = .enum, .native_kind = .enum, .idl = "SFrameTransformErrorEventType", .name = "SFrameTransformErrorEventType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 92, .structural_status = .integrated },
        structural.Member{ .id = "SFrameTransformErrorEvent/attribute/frame/034359208f40f150669019de", .name = "frame", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"frame\",\"static\":false,\"special\":[],\"type\":\"(RTCEncodedVideoFrame or RTCEncodedAudioFrame)\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "union/55dc3dbe764292022dcfc0a7", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/RTCEncodedVideoFrame", .kind = .interface, .native_kind = .reference, .idl = "RTCEncodedVideoFrame", .name = "RTCEncodedVideoFrame", .nullable = false }, .{ .id = "webref/interface/RTCEncodedAudioFrame", .kind = .interface, .native_kind = .reference, .idl = "RTCEncodedAudioFrame", .name = "RTCEncodedAudioFrame", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 94, .structural_status = .integrated },
        structural.Member{ .id = "SFrameTransformErrorEvent/attribute/keyID/4d179e6490b4fd44e647f152", .name = "keyID", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"keyID\",\"static\":false,\"special\":[],\"type\":\"CryptoKeyID?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CryptoKeyID", .kind = .typedef, .native_kind = .typedef, .idl = "CryptoKeyID", .name = "CryptoKeyID", .nullable = true, .target = &.{ .id = "union/e5a7b047392bc11e40359ba9", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 93, .structural_status = .integrated },
        structural.Member{ .id = "SFrameTransformErrorEvent/constructor/constructor/7e1082d1bb3b9c2c85fbafb0", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"SFrameTransformErrorEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/SFrameTransformErrorEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "SFrameTransformErrorEventInit", .name = "SFrameTransformErrorEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 90, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
