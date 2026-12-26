// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: edit-context.idl:63
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/TextFormatInit",
    .name = "TextFormatInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "edit-context.idl",
    .source_line = 63,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/TextFormatInit/dictionary-member/rangeEnd/bfb9bdb2a111c7dc773db621", .name = "rangeEnd", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rangeEnd\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "edit-context.idl", .source_line = 65, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TextFormatInit/dictionary-member/rangeStart/9b83b6c071fb738e70cf262e", .name = "rangeStart", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rangeStart\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "edit-context.idl", .source_line = 64, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TextFormatInit/dictionary-member/underlineStyle/7770f30ce9e89735aaaf8e72", .name = "underlineStyle", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"underlineStyle\",\"static\":false,\"special\":[],\"type\":\"UnderlineStyle\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/UnderlineStyle", .kind = .enum, .native_kind = .enum, .idl = "UnderlineStyle", .name = "UnderlineStyle", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"none\"", .source_file = "edit-context.idl", .source_line = 66, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TextFormatInit/dictionary-member/underlineThickness/86b0a7b86eb955db3903f278", .name = "underlineThickness", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"underlineThickness\",\"static\":false,\"special\":[],\"type\":\"UnderlineThickness\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/UnderlineThickness", .kind = .enum, .native_kind = .enum, .idl = "UnderlineThickness", .name = "UnderlineThickness", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"none\"", .source_file = "edit-context.idl", .source_line = 67, .structural_status = .integrated }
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
