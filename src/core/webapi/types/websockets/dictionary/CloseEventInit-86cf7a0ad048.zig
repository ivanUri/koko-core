// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: websockets.idl:44
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CloseEventInit",
    .name = "CloseEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "websockets.idl",
    .source_line = 44,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/CloseEventInit/dictionary-member/code/b059749765b6e83113ea1ec3", .name = "code", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"code\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "websockets.idl", .source_line = 46, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CloseEventInit/dictionary-member/reason/f40036c85920c179737f1922", .name = "reason", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"reason\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "websockets.idl", .source_line = 47, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CloseEventInit/dictionary-member/wasClean/0a0f92f2db1491f7372afad0", .name = "wasClean", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"wasClean\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "websockets.idl", .source_line = 45, .structural_status = .integrated }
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
