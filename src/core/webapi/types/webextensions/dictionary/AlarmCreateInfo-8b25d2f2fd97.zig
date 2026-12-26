// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webextensions.idl:28
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AlarmCreateInfo",
    .name = "AlarmCreateInfo",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webextensions.idl",
    .source_line = 28,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AlarmCreateInfo/dictionary-member/delayInMinutes/c258844e460bf496ccd3b244", .name = "delayInMinutes", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"delayInMinutes\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webextensions.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AlarmCreateInfo/dictionary-member/name/4d2fff7f377ba8c44a3286a5", .name = "name", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webextensions.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AlarmCreateInfo/dictionary-member/periodInMinutes/0ef7cea07c9b030041664087", .name = "periodInMinutes", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"periodInMinutes\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webextensions.idl", .source_line = 32, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AlarmCreateInfo/dictionary-member/persistAcrossSessions/93212262b7a9807faa6f3e40", .name = "persistAcrossSessions", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"persistAcrossSessions\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webextensions.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AlarmCreateInfo/dictionary-member/when/261d82efd28501c8f4a52cdd", .name = "when", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"when\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webextensions.idl", .source_line = 30, .structural_status = .integrated }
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
