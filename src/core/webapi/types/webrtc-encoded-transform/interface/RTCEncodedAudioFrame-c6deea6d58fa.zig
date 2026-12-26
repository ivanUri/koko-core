// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-encoded-transform.idl:147
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RTCEncodedAudioFrame",
    .name = "RTCEncodedAudioFrame",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "webrtc-encoded-transform.idl",
    .source_line = 147,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "RTCEncodedAudioFrame/attribute/data/93602bbe7988577ec200893a", .name = "data", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 149, .structural_status = .integrated },
        .{ .id = "RTCEncodedAudioFrame/constructor/constructor/db110df49b05b41c18803e46", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"RTCEncodedAudioFrame\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"RTCEncodedAudioFrameOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "originalFrame", .type = .{ .kind = .interface, .native_kind = .reference, .idl = "RTCEncodedAudioFrame", .name = "RTCEncodedAudioFrame", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCEncodedAudioFrameOptions", .name = "RTCEncodedAudioFrameOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 148, .structural_status = .integrated },
        .{ .id = "RTCEncodedAudioFrame/operation/getMetadata/d6e634c08b7a0283dd8cebec", .name = "getMetadata", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getMetadata\",\"static\":false,\"special\":[],\"type\":\"RTCEncodedAudioFrameMetadata\",\"returnType\":\"RTCEncodedAudioFrameMetadata\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCEncodedAudioFrameMetadata", .name = "RTCEncodedAudioFrameMetadata", .nullable = false }, .return_type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCEncodedAudioFrameMetadata", .name = "RTCEncodedAudioFrameMetadata", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 150, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
