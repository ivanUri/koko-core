// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:474
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RTCTrackEvent",
    .name = "RTCTrackEvent",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 474,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "RTCTrackEvent/attribute/receiver/63b80519715bc1dbf6781b99", .name = "receiver", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"receiver\",\"static\":false,\"special\":[],\"type\":\"RTCRtpReceiver\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/RTCRtpReceiver", .kind = .interface, .native_kind = .reference, .idl = "RTCRtpReceiver", .name = "RTCRtpReceiver", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 476, .structural_status = .integrated },
        structural.Member{ .id = "RTCTrackEvent/attribute/streams/e87067cb0999739975079726", .name = "streams", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"streams\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<MediaStream>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/MediaStream", .kind = .interface, .native_kind = .reference, .idl = "MediaStream", .name = "MediaStream", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 478, .structural_status = .integrated },
        structural.Member{ .id = "RTCTrackEvent/attribute/track/7d572f04ccf29ed9617e639a", .name = "track", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"track\",\"static\":false,\"special\":[],\"type\":\"MediaStreamTrack\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MediaStreamTrack", .kind = .interface, .native_kind = .reference, .idl = "MediaStreamTrack", .name = "MediaStreamTrack", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 477, .structural_status = .integrated },
        structural.Member{ .id = "RTCTrackEvent/attribute/transceiver/8e5fafeb23dc75c9274b5c0e", .name = "transceiver", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"transceiver\",\"static\":false,\"special\":[],\"type\":\"RTCRtpTransceiver\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/RTCRtpTransceiver", .kind = .interface, .native_kind = .reference, .idl = "RTCRtpTransceiver", .name = "RTCRtpTransceiver", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 479, .structural_status = .integrated },
        structural.Member{ .id = "RTCTrackEvent/constructor/constructor/1166d5dd953379e938884426", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"RTCTrackEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/RTCTrackEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCTrackEventInit", .name = "RTCTrackEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webrtc.idl", .source_line = 475, .structural_status = .integrated }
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
