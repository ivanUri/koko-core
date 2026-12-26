// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: performance-measure-memory.idl:23
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MemoryAttributionContainer",
    .name = "MemoryAttributionContainer",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "performance-measure-memory.idl",
    .source_line = 23,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MemoryAttributionContainer/dictionary-member/id/ea5f400ac4b65e2542b71ef6", .name = "id", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "performance-measure-memory.idl", .source_line = 24, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MemoryAttributionContainer/dictionary-member/src/929f52b3e1ec6368332e2b27", .name = "src", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"src\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "performance-measure-memory.idl", .source_line = 25, .structural_status = .integrated }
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
