// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:686
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLLayerNormalizationOptions",
    .name = "MLLayerNormalizationOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 686,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "MLOperatorOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MLLayerNormalizationOptions/dictionary-member/axes/07b22f9143d130a7aec8b8cf", .name = "axes", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"axes\",\"static\":false,\"special\":[],\"type\":\"sequence<[EnforceRange]unsigned long>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 689, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLLayerNormalizationOptions/dictionary-member/bias/5db41c654f571cc628f0deae", .name = "bias", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bias\",\"static\":false,\"special\":[],\"type\":\"MLOperand\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MLOperand", .kind = .interface, .native_kind = .reference, .idl = "MLOperand", .name = "MLOperand", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 688, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLLayerNormalizationOptions/dictionary-member/epsilon/599f05381dd6787bf2b6f37b", .name = "epsilon", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"epsilon\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1e-5", .source_file = "webnn.idl", .source_line = 690, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLLayerNormalizationOptions/dictionary-member/scale/355cc03f742cff0c1aeb8763", .name = "scale", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"scale\",\"static\":false,\"special\":[],\"type\":\"MLOperand\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MLOperand", .kind = .interface, .native_kind = .reference, .idl = "MLOperand", .name = "MLOperand", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 687, .structural_status = .integrated }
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
