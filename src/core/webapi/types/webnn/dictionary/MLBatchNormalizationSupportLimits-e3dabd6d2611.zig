// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:200
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLBatchNormalizationSupportLimits",
    .name = "MLBatchNormalizationSupportLimits",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 200,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MLBatchNormalizationSupportLimits/dictionary-member/bias/5db41c654f571cc628f0deae", .name = "bias", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bias\",\"static\":false,\"special\":[],\"type\":\"MLTensorLimits\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MLTensorLimits", .kind = .dictionary, .native_kind = .dictionary, .idl = "MLTensorLimits", .name = "MLTensorLimits", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 205, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLBatchNormalizationSupportLimits/dictionary-member/input/e0544f7b3ab11855d92e325c", .name = "input", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"input\",\"static\":false,\"special\":[],\"type\":\"MLTensorLimits\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MLTensorLimits", .kind = .dictionary, .native_kind = .dictionary, .idl = "MLTensorLimits", .name = "MLTensorLimits", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 201, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLBatchNormalizationSupportLimits/dictionary-member/mean/5d622c7b351ac79ae1683e4a", .name = "mean", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mean\",\"static\":false,\"special\":[],\"type\":\"MLTensorLimits\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MLTensorLimits", .kind = .dictionary, .native_kind = .dictionary, .idl = "MLTensorLimits", .name = "MLTensorLimits", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 202, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLBatchNormalizationSupportLimits/dictionary-member/output/256a0d24d332bc483a96456b", .name = "output", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"output\",\"static\":false,\"special\":[],\"type\":\"MLTensorLimits\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MLTensorLimits", .kind = .dictionary, .native_kind = .dictionary, .idl = "MLTensorLimits", .name = "MLTensorLimits", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 206, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLBatchNormalizationSupportLimits/dictionary-member/scale/355cc03f742cff0c1aeb8763", .name = "scale", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"scale\",\"static\":false,\"special\":[],\"type\":\"MLTensorLimits\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MLTensorLimits", .kind = .dictionary, .native_kind = .dictionary, .idl = "MLTensorLimits", .name = "MLTensorLimits", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 204, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLBatchNormalizationSupportLimits/dictionary-member/variance/3a65433477757be3e0edf37a", .name = "variance", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"variance\",\"static\":false,\"special\":[],\"type\":\"MLTensorLimits\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MLTensorLimits", .kind = .dictionary, .native_kind = .dictionary, .idl = "MLTensorLimits", .name = "MLTensorLimits", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 203, .structural_status = .integrated }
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
