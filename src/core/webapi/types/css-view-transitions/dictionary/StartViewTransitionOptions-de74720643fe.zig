// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-view-transitions.idl:15
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/StartViewTransitionOptions",
    .name = "StartViewTransitionOptions",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "css-view-transitions.idl",
    .source_line = 15,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/StartViewTransitionOptions/dictionary-member/types/1ae2cfc714ca0f7302e6f845", .name = "types", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"types\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = true, .children = &.{ .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "css-view-transitions.idl", .source_line = 17, .structural_status = .integrated },
        .{ .id = "dictionary/StartViewTransitionOptions/dictionary-member/update/e2cc72b01557b416d4e7bfec", .name = "update", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"update\",\"static\":false,\"special\":[],\"type\":\"ViewTransitionUpdateCallback?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .callback, .native_kind = .callback, .idl = "ViewTransitionUpdateCallback", .name = "ViewTransitionUpdateCallback", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "css-view-transitions.idl", .source_line = 16, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
