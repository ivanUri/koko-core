// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:732
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLLstmOptions",
    .name = "MLLstmOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 732,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "MLOperatorOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MLLstmOptions/dictionary-member/activations/0fac62af89f209cc1b194a30", .name = "activations", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"activations\",\"static\":false,\"special\":[],\"type\":\"sequence<MLRecurrentNetworkActivation>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/enum/MLRecurrentNetworkActivation", .kind = .enum, .native_kind = .enum, .idl = "MLRecurrentNetworkActivation", .name = "MLRecurrentNetworkActivation", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 741, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLLstmOptions/dictionary-member/bias/5db41c654f571cc628f0deae", .name = "bias", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bias\",\"static\":false,\"special\":[],\"type\":\"MLOperand\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MLOperand", .kind = .interface, .native_kind = .reference, .idl = "MLOperand", .name = "MLOperand", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 733, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLLstmOptions/dictionary-member/direction/7929003a94b1a446a783feb7", .name = "direction", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"direction\",\"static\":false,\"special\":[],\"type\":\"MLRecurrentNetworkDirection\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MLRecurrentNetworkDirection", .kind = .enum, .native_kind = .enum, .idl = "MLRecurrentNetworkDirection", .name = "MLRecurrentNetworkDirection", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"forward\"", .source_file = "webnn.idl", .source_line = 739, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLLstmOptions/dictionary-member/initialCellState/861186250f644a1536540eb1", .name = "initialCellState", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"initialCellState\",\"static\":false,\"special\":[],\"type\":\"MLOperand\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MLOperand", .kind = .interface, .native_kind = .reference, .idl = "MLOperand", .name = "MLOperand", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 737, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLLstmOptions/dictionary-member/initialHiddenState/36e7810516f84719ce2e90e9", .name = "initialHiddenState", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"initialHiddenState\",\"static\":false,\"special\":[],\"type\":\"MLOperand\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MLOperand", .kind = .interface, .native_kind = .reference, .idl = "MLOperand", .name = "MLOperand", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 736, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLLstmOptions/dictionary-member/layout/6c415a0ae3b995d4c6974dcd", .name = "layout", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"layout\",\"static\":false,\"special\":[],\"type\":\"MLLstmWeightLayout\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MLLstmWeightLayout", .kind = .enum, .native_kind = .enum, .idl = "MLLstmWeightLayout", .name = "MLLstmWeightLayout", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"iofg\"", .source_file = "webnn.idl", .source_line = 740, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLLstmOptions/dictionary-member/peepholeWeight/804f8a44b22110e0a13abaa3", .name = "peepholeWeight", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"peepholeWeight\",\"static\":false,\"special\":[],\"type\":\"MLOperand\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MLOperand", .kind = .interface, .native_kind = .reference, .idl = "MLOperand", .name = "MLOperand", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 735, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLLstmOptions/dictionary-member/recurrentBias/8ca7b2c98291090e69144e25", .name = "recurrentBias", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"recurrentBias\",\"static\":false,\"special\":[],\"type\":\"MLOperand\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MLOperand", .kind = .interface, .native_kind = .reference, .idl = "MLOperand", .name = "MLOperand", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 734, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLLstmOptions/dictionary-member/returnSequence/7793563c52839623d17cea7d", .name = "returnSequence", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"returnSequence\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webnn.idl", .source_line = 738, .structural_status = .integrated }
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
