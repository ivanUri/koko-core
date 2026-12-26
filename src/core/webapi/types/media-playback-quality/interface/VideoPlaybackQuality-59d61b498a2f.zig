// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: media-playback-quality.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/VideoPlaybackQuality",
    .name = "VideoPlaybackQuality",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "media-playback-quality.idl",
    .source_line = 11,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "VideoPlaybackQuality/attribute/corruptedVideoFrames/4ff4e5211edd86770cf1f051", .name = "corruptedVideoFrames", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"corruptedVideoFrames\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-playback-quality.idl", .source_line = 17, .structural_status = .integrated },
        .{ .id = "VideoPlaybackQuality/attribute/creationTime/64141febec8ced4d3e3e65a2", .name = "creationTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"creationTime\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = .{ .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-playback-quality.idl", .source_line = 12, .structural_status = .integrated },
        .{ .id = "VideoPlaybackQuality/attribute/droppedVideoFrames/d8996d951d2c4a80d754982f", .name = "droppedVideoFrames", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"droppedVideoFrames\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-playback-quality.idl", .source_line = 13, .structural_status = .integrated },
        .{ .id = "VideoPlaybackQuality/attribute/totalVideoFrames/183924a52286496fa5bb848c", .name = "totalVideoFrames", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"totalVideoFrames\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-playback-quality.idl", .source_line = 14, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
