// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:820
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLPadOptions",
    .name = "MLPadOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 820,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "MLOperatorOptions",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/MLPadOptions/dictionary-member/mode/be59e47846a4e4bc74a24cb9", .name = "mode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mode\",\"static\":false,\"special\":[],\"type\":\"MLPaddingMode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MLPaddingMode", .kind = .@"enum", .native_kind = .@"enum", .idl = "MLPaddingMode", .name = "MLPaddingMode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"constant\"", .source_file = "webnn.idl", .source_line = 821, .structural_status = .integrated }, structural.Member{ .id = "dictionary/MLPadOptions/dictionary-member/value/b3c4014fee55989a2a71ad45", .name = "value", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"value\",\"static\":false,\"special\":[],\"type\":\"MLNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/MLNumber", .kind = .typedef, .native_kind = .typedef, .idl = "MLNumber", .name = "MLNumber", .nullable = false, .target = &.{ .id = "union/e5205446147d3c0c06c4c4c5", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webnn.idl", .source_line = 822, .structural_status = .integrated } },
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
