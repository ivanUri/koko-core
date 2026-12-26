// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2504
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SanitizerElementNamespaceWithAttributes",
    .name = "SanitizerElementNamespaceWithAttributes",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2504,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "SanitizerElementNamespace",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/SanitizerElementNamespaceWithAttributes/dictionary-member/attributes/b8c51bc8c6400967a224499b", .name = "attributes", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"attributes\",\"static\":false,\"special\":[],\"type\":\"sequence<SanitizerAttribute>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .typedef, .native_kind = .typedef, .idl = "SanitizerAttribute", .name = "SanitizerAttribute", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2505, .structural_status = .integrated },
        .{ .id = "dictionary/SanitizerElementNamespaceWithAttributes/dictionary-member/removeAttributes/bcc0d35781079f94d6d58b41", .name = "removeAttributes", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"removeAttributes\",\"static\":false,\"special\":[],\"type\":\"sequence<SanitizerAttribute>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .typedef, .native_kind = .typedef, .idl = "SanitizerAttribute", .name = "SanitizerAttribute", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2506, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
