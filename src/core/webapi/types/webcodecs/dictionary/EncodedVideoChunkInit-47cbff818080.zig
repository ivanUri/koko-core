// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:254
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/EncodedVideoChunkInit",
    .name = "EncodedVideoChunkInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 254,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/EncodedVideoChunkInit/dictionary-member/data/0a0aefb5e60282c9eb003100", .name = "data", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"AllowSharedBufferSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "AllowSharedBufferSource", .name = "AllowSharedBufferSource", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 258, .structural_status = .integrated },
        .{ .id = "dictionary/EncodedVideoChunkInit/dictionary-member/duration/371eae08e149e4be42660f7b", .name = "duration", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"duration\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 257, .structural_status = .integrated },
        .{ .id = "dictionary/EncodedVideoChunkInit/dictionary-member/timestamp/76a6b941595186b1f0250dff", .name = "timestamp", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"timestamp\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]long long", .name = "[EnforceRange]long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 256, .structural_status = .integrated },
        .{ .id = "dictionary/EncodedVideoChunkInit/dictionary-member/transfer/becf35786b4bc5454c651b8f", .name = "transfer", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"transfer\",\"static\":false,\"special\":[],\"type\":\"sequence<ArrayBuffer>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "webcodecs.idl", .source_line = 259, .structural_status = .integrated },
        .{ .id = "dictionary/EncodedVideoChunkInit/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"EncodedVideoChunkType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .enum, .native_kind = .enum, .idl = "EncodedVideoChunkType", .name = "EncodedVideoChunkType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 255, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
