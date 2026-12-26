// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1690
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ValidityStateFlags",
    .name = "ValidityStateFlags",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1690,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ValidityStateFlags/dictionary-member/badInput/5795f8fb4ee39e97f4e5600b", .name = "badInput", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"badInput\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "html.idl", .source_line = 1699, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ValidityStateFlags/dictionary-member/customError/3817d7b73cc71035c82ae6ab", .name = "customError", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"customError\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "html.idl", .source_line = 1700, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ValidityStateFlags/dictionary-member/patternMismatch/d5d4e526fdd95b75cd5cf4ae", .name = "patternMismatch", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"patternMismatch\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "html.idl", .source_line = 1693, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ValidityStateFlags/dictionary-member/rangeOverflow/5880398056a0e365b94663e3", .name = "rangeOverflow", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rangeOverflow\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "html.idl", .source_line = 1697, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ValidityStateFlags/dictionary-member/rangeUnderflow/44d6646b71cf31cf1c8b5112", .name = "rangeUnderflow", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rangeUnderflow\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "html.idl", .source_line = 1696, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ValidityStateFlags/dictionary-member/stepMismatch/90962294703bbf3ae2cc640b", .name = "stepMismatch", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"stepMismatch\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "html.idl", .source_line = 1698, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ValidityStateFlags/dictionary-member/tooLong/6cf91c15615392c7de0a5101", .name = "tooLong", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"tooLong\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "html.idl", .source_line = 1694, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ValidityStateFlags/dictionary-member/tooShort/bab350b09b669f747ecabc38", .name = "tooShort", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"tooShort\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "html.idl", .source_line = 1695, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ValidityStateFlags/dictionary-member/typeMismatch/79f753c2779e5f66a8c62ffc", .name = "typeMismatch", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"typeMismatch\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "html.idl", .source_line = 1692, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ValidityStateFlags/dictionary-member/valueMissing/acc788f1841b70af740fdeb6", .name = "valueMissing", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"valueMissing\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "html.idl", .source_line = 1691, .structural_status = .integrated }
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
