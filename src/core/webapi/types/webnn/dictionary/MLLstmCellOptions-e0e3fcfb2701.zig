// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:771
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLLstmCellOptions",
    .name = "MLLstmCellOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 771,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "MLOperatorOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MLLstmCellOptions/dictionary-member/activations/0fac62af89f209cc1b194a30", .name = "activations", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"activations\",\"static\":false,\"special\":[],\"type\":\"sequence<MLRecurrentNetworkActivation>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/enum/MLRecurrentNetworkActivation", .kind = .enum, .native_kind = .enum, .idl = "MLRecurrentNetworkActivation", .name = "MLRecurrentNetworkActivation", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 776, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLLstmCellOptions/dictionary-member/bias/5db41c654f571cc628f0deae", .name = "bias", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bias\",\"static\":false,\"special\":[],\"type\":\"MLOperand\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MLOperand", .kind = .interface, .native_kind = .reference, .idl = "MLOperand", .name = "MLOperand", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 772, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLLstmCellOptions/dictionary-member/layout/6c415a0ae3b995d4c6974dcd", .name = "layout", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"layout\",\"static\":false,\"special\":[],\"type\":\"MLLstmWeightLayout\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MLLstmWeightLayout", .kind = .enum, .native_kind = .enum, .idl = "MLLstmWeightLayout", .name = "MLLstmWeightLayout", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"iofg\"", .source_file = "webnn.idl", .source_line = 775, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLLstmCellOptions/dictionary-member/peepholeWeight/804f8a44b22110e0a13abaa3", .name = "peepholeWeight", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"peepholeWeight\",\"static\":false,\"special\":[],\"type\":\"MLOperand\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MLOperand", .kind = .interface, .native_kind = .reference, .idl = "MLOperand", .name = "MLOperand", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 774, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLLstmCellOptions/dictionary-member/recurrentBias/8ca7b2c98291090e69144e25", .name = "recurrentBias", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"recurrentBias\",\"static\":false,\"special\":[],\"type\":\"MLOperand\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MLOperand", .kind = .interface, .native_kind = .reference, .idl = "MLOperand", .name = "MLOperand", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 773, .structural_status = .integrated }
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
