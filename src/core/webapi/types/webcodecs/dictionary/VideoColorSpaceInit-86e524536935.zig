// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:453
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/VideoColorSpaceInit",
    .name = "VideoColorSpaceInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 453,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/VideoColorSpaceInit/dictionary-member/fullRange/ce4c2e3157e72368ba21346a", .name = "fullRange", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"fullRange\",\"static\":false,\"special\":[],\"type\":\"boolean?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "webcodecs.idl", .source_line = 457, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoColorSpaceInit/dictionary-member/matrix/60c2bcbc5a6922ddb794f073", .name = "matrix", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"matrix\",\"static\":false,\"special\":[],\"type\":\"VideoMatrixCoefficients?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/VideoMatrixCoefficients", .kind = .enum, .native_kind = .enum, .idl = "VideoMatrixCoefficients", .name = "VideoMatrixCoefficients", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "webcodecs.idl", .source_line = 456, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoColorSpaceInit/dictionary-member/primaries/c0b8211e2091c6bb166c6f70", .name = "primaries", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"primaries\",\"static\":false,\"special\":[],\"type\":\"VideoColorPrimaries?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/VideoColorPrimaries", .kind = .enum, .native_kind = .enum, .idl = "VideoColorPrimaries", .name = "VideoColorPrimaries", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "webcodecs.idl", .source_line = 454, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoColorSpaceInit/dictionary-member/transfer/becf35786b4bc5454c651b8f", .name = "transfer", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"transfer\",\"static\":false,\"special\":[],\"type\":\"VideoTransferCharacteristics?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/VideoTransferCharacteristics", .kind = .enum, .native_kind = .enum, .idl = "VideoTransferCharacteristics", .name = "VideoTransferCharacteristics", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "webcodecs.idl", .source_line = 455, .structural_status = .integrated }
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
