// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-encoded-transform.idl:130
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RTCEncodedVideoFrame",
    .name = "RTCEncodedVideoFrame",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "webrtc-encoded-transform.idl",
    .source_line = 130,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "RTCEncodedVideoFrame/attribute/data/93602bbe7988577ec200893a", .name = "data", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 133, .structural_status = .integrated },
        structural.Member{ .id = "RTCEncodedVideoFrame/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"EncodedVideoChunkType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/EncodedVideoChunkType", .kind = .enum, .native_kind = .enum, .idl = "EncodedVideoChunkType", .name = "EncodedVideoChunkType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 132, .structural_status = .integrated },
        structural.Member{ .id = "RTCEncodedVideoFrame/constructor/constructor/388379d9b2e5fb2b6e4db260", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"RTCEncodedVideoFrame\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"RTCEncodedVideoFrameOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "originalFrame", .type = .{ .id = "webref/interface/RTCEncodedVideoFrame", .kind = .interface, .native_kind = .reference, .idl = "RTCEncodedVideoFrame", .name = "RTCEncodedVideoFrame", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/RTCEncodedVideoFrameOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCEncodedVideoFrameOptions", .name = "RTCEncodedVideoFrameOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 131, .structural_status = .integrated },
        structural.Member{ .id = "RTCEncodedVideoFrame/operation/getMetadata/d6e634c08b7a0283dd8cebec", .name = "getMetadata", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getMetadata\",\"static\":false,\"special\":[],\"type\":\"RTCEncodedVideoFrameMetadata\",\"returnType\":\"RTCEncodedVideoFrameMetadata\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/RTCEncodedVideoFrameMetadata", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCEncodedVideoFrameMetadata", .name = "RTCEncodedVideoFrameMetadata", .nullable = false }, .return_type = .{ .id = "webref/dictionary/RTCEncodedVideoFrameMetadata", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCEncodedVideoFrameMetadata", .name = "RTCEncodedVideoFrameMetadata", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 134, .structural_status = .integrated }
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
