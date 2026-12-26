// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: edit-context.idl:42
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/TextUpdateEventInit",
    .name = "TextUpdateEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "edit-context.idl",
    .source_line = 42,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/TextUpdateEventInit/dictionary-member/selectionEnd/d9367ec7d8467511ad04a8f4", .name = "selectionEnd", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"selectionEnd\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "edit-context.idl", .source_line = 47, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TextUpdateEventInit/dictionary-member/selectionStart/c525675a257bfed09ed446af", .name = "selectionStart", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"selectionStart\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "edit-context.idl", .source_line = 46, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TextUpdateEventInit/dictionary-member/text/0437431fc873ddb19831502d", .name = "text", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"text\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "edit-context.idl", .source_line = 45, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TextUpdateEventInit/dictionary-member/updateRangeEnd/d8b327a3115a7c90a23fccf2", .name = "updateRangeEnd", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"updateRangeEnd\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "edit-context.idl", .source_line = 44, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TextUpdateEventInit/dictionary-member/updateRangeStart/17ec52a8463f88582fd25ffb", .name = "updateRangeStart", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"updateRangeStart\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "edit-context.idl", .source_line = 43, .structural_status = .integrated }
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
