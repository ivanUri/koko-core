// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:110
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/EncodedVideoChunkMetadata",
    .name = "EncodedVideoChunkMetadata",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 110,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/EncodedVideoChunkMetadata/dictionary-member/alphaSideData/162bd1353958d544dff99eae", .name = "alphaSideData", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"alphaSideData\",\"static\":false,\"special\":[],\"type\":\"BufferSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/BufferSource", .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = &.{ .id = "union/2fe6f6658704a537ea27557c", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 113, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/EncodedVideoChunkMetadata/dictionary-member/decoderConfig/5bddbc392d7c257f5cd6b7cf", .name = "decoderConfig", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"decoderConfig\",\"static\":false,\"special\":[],\"type\":\"VideoDecoderConfig\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/VideoDecoderConfig", .kind = .dictionary, .native_kind = .dictionary, .idl = "VideoDecoderConfig", .name = "VideoDecoderConfig", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 111, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/EncodedVideoChunkMetadata/dictionary-member/svc/6683536513cc4c653acb101a", .name = "svc", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"svc\",\"static\":false,\"special\":[],\"type\":\"SvcOutputMetadata\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/SvcOutputMetadata", .kind = .dictionary, .native_kind = .dictionary, .idl = "SvcOutputMetadata", .name = "SvcOutputMetadata", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 112, .structural_status = .integrated }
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
