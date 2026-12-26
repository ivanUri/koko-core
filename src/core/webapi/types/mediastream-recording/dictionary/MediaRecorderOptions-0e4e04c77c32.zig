// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediastream-recording.idl:31
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MediaRecorderOptions",
    .name = "MediaRecorderOptions",
    .kind = .dictionary,
    .specification = "STREAMS",
    .source_file = "mediastream-recording.idl",
    .source_line = 31,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MediaRecorderOptions/dictionary-member/audioBitrateMode/cab63e9c1e5617db6c0c6594", .name = "audioBitrateMode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"audioBitrateMode\",\"static\":false,\"special\":[],\"type\":\"BitrateMode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/BitrateMode", .kind = .enum, .native_kind = .enum, .idl = "BitrateMode", .name = "BitrateMode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"variable\"", .source_file = "mediastream-recording.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaRecorderOptions/dictionary-member/audioBitsPerSecond/757e9b534bf24b7cd4e48e01", .name = "audioBitsPerSecond", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"audioBitsPerSecond\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediastream-recording.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaRecorderOptions/dictionary-member/bitsPerSecond/358bf86c288af637e223c046", .name = "bitsPerSecond", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bitsPerSecond\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediastream-recording.idl", .source_line = 35, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaRecorderOptions/dictionary-member/mimeType/0585871cda51d1ef21fb73cb", .name = "mimeType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mimeType\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "mediastream-recording.idl", .source_line = 32, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaRecorderOptions/dictionary-member/videoBitsPerSecond/81eacd8093c6e23aa1c2565f", .name = "videoBitsPerSecond", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"videoBitsPerSecond\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediastream-recording.idl", .source_line = 34, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaRecorderOptions/dictionary-member/videoKeyFrameIntervalCount/529c9be4329a0f6532113dc4", .name = "videoKeyFrameIntervalCount", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"videoKeyFrameIntervalCount\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediastream-recording.idl", .source_line = 38, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaRecorderOptions/dictionary-member/videoKeyFrameIntervalDuration/9c01ebe2ecf7941de99fda74", .name = "videoKeyFrameIntervalDuration", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"videoKeyFrameIntervalDuration\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediastream-recording.idl", .source_line = 37, .structural_status = .integrated }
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
