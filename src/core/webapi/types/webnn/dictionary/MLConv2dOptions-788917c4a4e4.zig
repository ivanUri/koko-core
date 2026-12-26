// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:258
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLConv2dOptions",
    .name = "MLConv2dOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 258,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "MLOperatorOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MLConv2dOptions/dictionary-member/bias/5db41c654f571cc628f0deae", .name = "bias", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bias\",\"static\":false,\"special\":[],\"type\":\"MLOperand\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MLOperand", .kind = .interface, .native_kind = .reference, .idl = "MLOperand", .name = "MLOperand", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 265, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLConv2dOptions/dictionary-member/dilations/90bd484e7083571b401a632f", .name = "dilations", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"dilations\",\"static\":false,\"special\":[],\"type\":\"sequence<[EnforceRange]unsigned long>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 261, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLConv2dOptions/dictionary-member/filterLayout/30eefc346c4596e6943c5d2d", .name = "filterLayout", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"filterLayout\",\"static\":false,\"special\":[],\"type\":\"MLConv2dFilterOperandLayout\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MLConv2dFilterOperandLayout", .kind = .enum, .native_kind = .enum, .idl = "MLConv2dFilterOperandLayout", .name = "MLConv2dFilterOperandLayout", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"oihw\"", .source_file = "webnn.idl", .source_line = 264, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLConv2dOptions/dictionary-member/groups/caa296e2ca8737ac86d90d77", .name = "groups", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"groups\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1", .source_file = "webnn.idl", .source_line = 262, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLConv2dOptions/dictionary-member/inputLayout/053620b05cf315e11ab1eb8c", .name = "inputLayout", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"inputLayout\",\"static\":false,\"special\":[],\"type\":\"MLInputOperandLayout\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MLInputOperandLayout", .kind = .enum, .native_kind = .enum, .idl = "MLInputOperandLayout", .name = "MLInputOperandLayout", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"nchw\"", .source_file = "webnn.idl", .source_line = 263, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLConv2dOptions/dictionary-member/padding/948a0bceefc3788fea96c894", .name = "padding", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"padding\",\"static\":false,\"special\":[],\"type\":\"sequence<[EnforceRange]unsigned long>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 259, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLConv2dOptions/dictionary-member/strides/9c547dafee906b414fd9e2c3", .name = "strides", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"strides\",\"static\":false,\"special\":[],\"type\":\"sequence<[EnforceRange]unsigned long>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 260, .structural_status = .integrated }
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
