// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:75
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLTensorLimits",
    .name = "MLTensorLimits",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 75,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/MLTensorLimits/dictionary-member/dataTypes/f7b9b9453ef82b255f9c497a", .name = "dataTypes", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"dataTypes\",\"static\":false,\"special\":[],\"type\":\"MLDataTypeList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "MLDataTypeList", .name = "MLDataTypeList", .nullable = false, .target = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 76, .structural_status = .integrated },
        .{ .id = "dictionary/MLTensorLimits/dictionary-member/rankRange/d32f0fa69602a489b0d04931", .name = "rankRange", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rankRange\",\"static\":false,\"special\":[],\"type\":\"MLRankRange\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "MLRankRange", .name = "MLRankRange", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 77, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
