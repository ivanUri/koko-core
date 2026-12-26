// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:244
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/EncodedVideoChunk",
    .name = "EncodedVideoChunk",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 244,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "EncodedVideoChunk/attribute/byteLength/c128f75485d0a4fb75e969d2", .name = "byteLength", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"byteLength\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 249, .structural_status = .integrated },
        structural.Member{ .id = "EncodedVideoChunk/attribute/duration/9eab9771858f8c33dbfb7824", .name = "duration", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"duration\",\"static\":false,\"special\":[],\"type\":\"unsigned long long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 248, .structural_status = .integrated },
        structural.Member{ .id = "EncodedVideoChunk/attribute/timestamp/3a26df764563b94153a585e0", .name = "timestamp", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"timestamp\",\"static\":false,\"special\":[],\"type\":\"long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/long long", .kind = .builtin, .native_kind = .i64, .idl = "long long", .name = "long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 247, .structural_status = .integrated },
        structural.Member{ .id = "EncodedVideoChunk/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"EncodedVideoChunkType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/EncodedVideoChunkType", .kind = .enum, .native_kind = .enum, .idl = "EncodedVideoChunkType", .name = "EncodedVideoChunkType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 246, .structural_status = .integrated },
        structural.Member{ .id = "EncodedVideoChunk/constructor/constructor/7d2335b577f6ef999c6c633d", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"EncodedVideoChunkInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "init", .type = .{ .id = "webref/dictionary/EncodedVideoChunkInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "EncodedVideoChunkInit", .name = "EncodedVideoChunkInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webcodecs.idl", .source_line = 245, .structural_status = .integrated },
        structural.Member{ .id = "EncodedVideoChunk/operation/copyTo/b1a7fcfb8a023ffdb209d2ab", .name = "copyTo", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"copyTo\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"AllowSharedBufferSource\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "destination", .type = .{ .id = "webref/typedef/AllowSharedBufferSource", .kind = .typedef, .native_kind = .typedef, .idl = "AllowSharedBufferSource", .name = "AllowSharedBufferSource", .nullable = false, .target = &.{ .id = "union/98c298e75d2f0163d06c13d6", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webcodecs.idl", .source_line = 251, .structural_status = .integrated }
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
