// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: local-font-access.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/QueryOptions",
    .name = "QueryOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "local-font-access.idl",
    .source_line = 11,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/QueryOptions/dictionary-member/postscriptNames/db0c8fae93b9679829e02c93", .name = "postscriptNames", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"postscriptNames\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "local-font-access.idl", .source_line = 12, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
