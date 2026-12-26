// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:443
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLQuantizeDequantizeLinearSupportLimits",
    .name = "MLQuantizeDequantizeLinearSupportLimits",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 443,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MLQuantizeDequantizeLinearSupportLimits/dictionary-member/input/e0544f7b3ab11855d92e325c", .name = "input", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"input\",\"static\":false,\"special\":[],\"type\":\"MLTensorLimits\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MLTensorLimits", .kind = .dictionary, .native_kind = .dictionary, .idl = "MLTensorLimits", .name = "MLTensorLimits", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 444, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLQuantizeDequantizeLinearSupportLimits/dictionary-member/output/256a0d24d332bc483a96456b", .name = "output", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"output\",\"static\":false,\"special\":[],\"type\":\"MLTensorLimits\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MLTensorLimits", .kind = .dictionary, .native_kind = .dictionary, .idl = "MLTensorLimits", .name = "MLTensorLimits", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 447, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLQuantizeDequantizeLinearSupportLimits/dictionary-member/scale/355cc03f742cff0c1aeb8763", .name = "scale", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"scale\",\"static\":false,\"special\":[],\"type\":\"MLTensorLimits\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MLTensorLimits", .kind = .dictionary, .native_kind = .dictionary, .idl = "MLTensorLimits", .name = "MLTensorLimits", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 445, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLQuantizeDequantizeLinearSupportLimits/dictionary-member/zeroPoint/b29daf99debea84c727beda9", .name = "zeroPoint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"zeroPoint\",\"static\":false,\"special\":[],\"type\":\"MLTensorLimits\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MLTensorLimits", .kind = .dictionary, .native_kind = .dictionary, .idl = "MLTensorLimits", .name = "MLTensorLimits", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 446, .structural_status = .integrated }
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
