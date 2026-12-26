// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webmcp.idl:34
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ToolAnnotations",
    .name = "ToolAnnotations",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webmcp.idl",
    .source_line = 34,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ToolAnnotations/dictionary-member/consequentialHint/d3e6ff43cd4721aaae3aeb11", .name = "consequentialHint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"consequentialHint\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webmcp.idl", .source_line = 37, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ToolAnnotations/dictionary-member/debugging/25dda3b59e6e0ee80749e235", .name = "debugging", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"debugging\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webmcp.idl", .source_line = 38, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ToolAnnotations/dictionary-member/readOnlyHint/9084adb666cc423bcd2e4313", .name = "readOnlyHint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"readOnlyHint\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webmcp.idl", .source_line = 35, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ToolAnnotations/dictionary-member/untrustedContentHint/3a647741aa405c259c6ee949", .name = "untrustedContentHint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"untrustedContentHint\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webmcp.idl", .source_line = 36, .structural_status = .integrated }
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
