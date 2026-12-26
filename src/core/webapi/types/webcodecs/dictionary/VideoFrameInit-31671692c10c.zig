// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:341
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/VideoFrameInit",
    .name = "VideoFrameInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 341,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/VideoFrameInit/dictionary-member/alpha/0f5d1af49ef271db40df23a5", .name = "alpha", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"alpha\",\"static\":false,\"special\":[],\"type\":\"AlphaOption\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/AlphaOption", .kind = .enum, .native_kind = .enum, .idl = "AlphaOption", .name = "AlphaOption", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"keep\"", .source_file = "webcodecs.idl", .source_line = 344, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoFrameInit/dictionary-member/displayHeight/c07704f98bf121260d5cf80e", .name = "displayHeight", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"displayHeight\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 356, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoFrameInit/dictionary-member/displayWidth/6b2f7d0ed593339ee9aba5cc", .name = "displayWidth", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"displayWidth\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 355, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoFrameInit/dictionary-member/duration/371eae08e149e4be42660f7b", .name = "duration", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"duration\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 342, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoFrameInit/dictionary-member/flip/ee62f8c288d9bd1b220169ce", .name = "flip", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"flip\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webcodecs.idl", .source_line = 352, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoFrameInit/dictionary-member/metadata/09da7256d8af07793271098d", .name = "metadata", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"metadata\",\"static\":false,\"special\":[],\"type\":\"VideoFrameMetadata\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/VideoFrameMetadata", .kind = .dictionary, .native_kind = .dictionary, .idl = "VideoFrameMetadata", .name = "VideoFrameMetadata", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 358, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoFrameInit/dictionary-member/rotation/739b021b61b4b1ac035d8d87", .name = "rotation", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rotation\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webcodecs.idl", .source_line = 351, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoFrameInit/dictionary-member/timestamp/76a6b941595186b1f0250dff", .name = "timestamp", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"timestamp\",\"static\":false,\"special\":[],\"type\":\"long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long long", .kind = .builtin, .native_kind = .i64, .idl = "long long", .name = "long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 343, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoFrameInit/dictionary-member/visibleRect/96e3ed94c12edf058a4f873e", .name = "visibleRect", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"visibleRect\",\"static\":false,\"special\":[],\"type\":\"DOMRectInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/DOMRectInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DOMRectInit", .name = "DOMRectInit", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 349, .structural_status = .integrated }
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
