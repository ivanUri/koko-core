// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:171
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLArgMinMaxOptions",
    .name = "MLArgMinMaxOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 171,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "MLOperatorOptions",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/MLArgMinMaxOptions/dictionary-member/keepDimensions/678acb75fc75183bbbfa2d3e", .name = "keepDimensions", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"keepDimensions\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webnn.idl", .source_line = 172, .structural_status = .integrated }, structural.Member{ .id = "dictionary/MLArgMinMaxOptions/dictionary-member/outputDataType/6518679a606bee22e3cc7a27", .name = "outputDataType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"outputDataType\",\"static\":false,\"special\":[],\"type\":\"MLOperandDataType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MLOperandDataType", .kind = .@"enum", .native_kind = .@"enum", .idl = "MLOperandDataType", .name = "MLOperandDataType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"int32\"", .source_file = "webnn.idl", .source_line = 173, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
