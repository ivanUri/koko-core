// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:188
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLBatchNormalizationOptions",
    .name = "MLBatchNormalizationOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 188,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "MLOperatorOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MLBatchNormalizationOptions/dictionary-member/axis/da1367a649413de0cc6ed3f9", .name = "axis", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"axis\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1", .source_file = "webnn.idl", .source_line = 191, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLBatchNormalizationOptions/dictionary-member/bias/5db41c654f571cc628f0deae", .name = "bias", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bias\",\"static\":false,\"special\":[],\"type\":\"MLOperand\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MLOperand", .kind = .interface, .native_kind = .reference, .idl = "MLOperand", .name = "MLOperand", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 190, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLBatchNormalizationOptions/dictionary-member/epsilon/599f05381dd6787bf2b6f37b", .name = "epsilon", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"epsilon\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1e-5", .source_file = "webnn.idl", .source_line = 192, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLBatchNormalizationOptions/dictionary-member/scale/355cc03f742cff0c1aeb8763", .name = "scale", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"scale\",\"static\":false,\"special\":[],\"type\":\"MLOperand\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MLOperand", .kind = .interface, .native_kind = .reference, .idl = "MLOperand", .name = "MLOperand", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 189, .structural_status = .integrated }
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
