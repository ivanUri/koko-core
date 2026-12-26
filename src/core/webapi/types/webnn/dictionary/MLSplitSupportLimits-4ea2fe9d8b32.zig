// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:1053
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLSplitSupportLimits",
    .name = "MLSplitSupportLimits",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 1053,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MLSplitSupportLimits/dictionary-member/input/e0544f7b3ab11855d92e325c", .name = "input", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"input\",\"static\":false,\"special\":[],\"type\":\"MLTensorLimits\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MLTensorLimits", .kind = .dictionary, .native_kind = .dictionary, .idl = "MLTensorLimits", .name = "MLTensorLimits", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 1054, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLSplitSupportLimits/dictionary-member/outputs/52f2f29baaa4936edb0f0d38", .name = "outputs", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"outputs\",\"static\":false,\"special\":[],\"type\":\"MLTensorLimits\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MLTensorLimits", .kind = .dictionary, .native_kind = .dictionary, .idl = "MLTensorLimits", .name = "MLTensorLimits", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 1055, .structural_status = .integrated }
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
