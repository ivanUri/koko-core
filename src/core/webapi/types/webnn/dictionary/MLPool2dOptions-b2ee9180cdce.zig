// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:841
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLPool2dOptions",
    .name = "MLPool2dOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 841,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "MLOperatorOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MLPool2dOptions/dictionary-member/dilations/90bd484e7083571b401a632f", .name = "dilations", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"dilations\",\"static\":false,\"special\":[],\"type\":\"sequence<[EnforceRange]unsigned long>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 845, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLPool2dOptions/dictionary-member/layout/6c415a0ae3b995d4c6974dcd", .name = "layout", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"layout\",\"static\":false,\"special\":[],\"type\":\"MLInputOperandLayout\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MLInputOperandLayout", .kind = .enum, .native_kind = .enum, .idl = "MLInputOperandLayout", .name = "MLInputOperandLayout", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"nchw\"", .source_file = "webnn.idl", .source_line = 846, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLPool2dOptions/dictionary-member/outputShapeRounding/b1d37026a0b7e44d367d20b4", .name = "outputShapeRounding", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"outputShapeRounding\",\"static\":false,\"special\":[],\"type\":\"MLRoundingType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MLRoundingType", .kind = .enum, .native_kind = .enum, .idl = "MLRoundingType", .name = "MLRoundingType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"floor\"", .source_file = "webnn.idl", .source_line = 847, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLPool2dOptions/dictionary-member/outputSizes/15ecea6979a08d562a4255b1", .name = "outputSizes", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"outputSizes\",\"static\":false,\"special\":[],\"type\":\"sequence<[EnforceRange]unsigned long>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 848, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLPool2dOptions/dictionary-member/padding/948a0bceefc3788fea96c894", .name = "padding", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"padding\",\"static\":false,\"special\":[],\"type\":\"sequence<[EnforceRange]unsigned long>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 843, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLPool2dOptions/dictionary-member/strides/9c547dafee906b414fd9e2c3", .name = "strides", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"strides\",\"static\":false,\"special\":[],\"type\":\"sequence<[EnforceRange]unsigned long>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 844, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLPool2dOptions/dictionary-member/windowDimensions/c249a35df246398e783cd2b1", .name = "windowDimensions", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"windowDimensions\",\"static\":false,\"special\":[],\"type\":\"sequence<[EnforceRange]unsigned long>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 842, .structural_status = .integrated }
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
