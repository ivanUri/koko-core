// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:201
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/VideoEncoderEncodeOptions",
    .name = "VideoEncoderEncodeOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 201,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/VideoEncoderEncodeOptions/dictionary-member/av1/68e16d56a82570a35fbde103", .name = "av1", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"av1\",\"static\":false,\"special\":[],\"type\":\"VideoEncoderEncodeOptionsForAv1\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/VideoEncoderEncodeOptionsForAv1", .kind = .dictionary, .native_kind = .dictionary, .idl = "VideoEncoderEncodeOptionsForAv1", .name = "VideoEncoderEncodeOptionsForAv1", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs-av1-codec-registration.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoEncoderEncodeOptions/dictionary-member/avc/91b866d4a9a18582aa791c3f", .name = "avc", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"avc\",\"static\":false,\"special\":[],\"type\":\"VideoEncoderEncodeOptionsForAvc\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/VideoEncoderEncodeOptionsForAvc", .kind = .dictionary, .native_kind = .dictionary, .idl = "VideoEncoderEncodeOptionsForAvc", .name = "VideoEncoderEncodeOptionsForAvc", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs-avc-codec-registration.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoEncoderEncodeOptions/dictionary-member/hevc/a89b57c7df69bdb2e17330d6", .name = "hevc", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"hevc\",\"static\":false,\"special\":[],\"type\":\"VideoEncoderEncodeOptionsForHevc\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/VideoEncoderEncodeOptionsForHevc", .kind = .dictionary, .native_kind = .dictionary, .idl = "VideoEncoderEncodeOptionsForHevc", .name = "VideoEncoderEncodeOptionsForHevc", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs-hevc-codec-registration.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoEncoderEncodeOptions/dictionary-member/keyFrame/ddcd2796d6f56f6e0ef3d150", .name = "keyFrame", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"keyFrame\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webcodecs.idl", .source_line = 202, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoEncoderEncodeOptions/dictionary-member/vp9/3ca2aa0ac2c8c15961e8338f", .name = "vp9", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"vp9\",\"static\":false,\"special\":[],\"type\":\"VideoEncoderEncodeOptionsForVp9\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/VideoEncoderEncodeOptionsForVp9", .kind = .dictionary, .native_kind = .dictionary, .idl = "VideoEncoderEncodeOptionsForVp9", .name = "VideoEncoderEncodeOptionsForVp9", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs-vp9-codec-registration.idl", .source_line = 7, .structural_status = .integrated }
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
