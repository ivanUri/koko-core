// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs-flac-codec-registration.idl:10
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/FlacEncoderConfig",
    .name = "FlacEncoderConfig",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs-flac-codec-registration.idl",
    .source_line = 10,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/FlacEncoderConfig/dictionary-member/blockSize/fa32d52b11dc862bac68f7e8", .name = "blockSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"blockSize\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webcodecs-flac-codec-registration.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FlacEncoderConfig/dictionary-member/compressLevel/dff79e9041197c008dc87d35", .name = "compressLevel", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"compressLevel\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "5", .source_file = "webcodecs-flac-codec-registration.idl", .source_line = 12, .structural_status = .integrated }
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
