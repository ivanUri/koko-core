// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: performance-measure-memory.idl:17
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MemoryAttribution",
    .name = "MemoryAttribution",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "performance-measure-memory.idl",
    .source_line = 17,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MemoryAttribution/dictionary-member/container/1f732bbde0d28dba47b2ea47", .name = "container", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"container\",\"static\":false,\"special\":[],\"type\":\"MemoryAttributionContainer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MemoryAttributionContainer", .kind = .dictionary, .native_kind = .dictionary, .idl = "MemoryAttributionContainer", .name = "MemoryAttributionContainer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "performance-measure-memory.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MemoryAttribution/dictionary-member/scope/1698b4ecc370685211e9993c", .name = "scope", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"scope\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "performance-measure-memory.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MemoryAttribution/dictionary-member/url/4b35051d7e6fe4ac07777372", .name = "url", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"url\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "performance-measure-memory.idl", .source_line = 18, .structural_status = .integrated }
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
