// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: performance-measure-memory.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MemoryBreakdownEntry",
    .name = "MemoryBreakdownEntry",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "performance-measure-memory.idl",
    .source_line = 11,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MemoryBreakdownEntry/dictionary-member/attribution/bf944b78172b894c7ff2412a", .name = "attribution", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"attribution\",\"static\":false,\"special\":[],\"type\":\"sequence<MemoryAttribution>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/MemoryAttribution", .kind = .dictionary, .native_kind = .dictionary, .idl = "MemoryAttribution", .name = "MemoryAttribution", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "performance-measure-memory.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MemoryBreakdownEntry/dictionary-member/bytes/44d22adae1ac4248b0655c39", .name = "bytes", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bytes\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "performance-measure-memory.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MemoryBreakdownEntry/dictionary-member/types/1ae2cfc714ca0f7302e6f845", .name = "types", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"types\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "performance-measure-memory.idl", .source_line = 14, .structural_status = .integrated }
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
