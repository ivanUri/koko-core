// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: prompt-api.idl:143
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/LanguageModelMessageContent",
    .name = "LanguageModelMessageContent",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "prompt-api.idl",
    .source_line = 143,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/LanguageModelMessageContent/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"LanguageModelMessageType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/LanguageModelMessageType", .kind = .@"enum", .native_kind = .@"enum", .idl = "LanguageModelMessageType", .name = "LanguageModelMessageType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 144, .structural_status = .integrated }, structural.Member{ .id = "dictionary/LanguageModelMessageContent/dictionary-member/value/b3c4014fee55989a2a71ad45", .name = "value", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"value\",\"static\":false,\"special\":[],\"type\":\"LanguageModelMessageValue\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/LanguageModelMessageValue", .kind = .typedef, .native_kind = .typedef, .idl = "LanguageModelMessageValue", .name = "LanguageModelMessageValue", .nullable = false, .target = &.{ .id = "union/ec8b8097c48a7e3ec824ce9d", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 145, .structural_status = .integrated } },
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
