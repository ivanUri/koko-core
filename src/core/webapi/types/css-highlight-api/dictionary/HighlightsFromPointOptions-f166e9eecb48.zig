// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-highlight-api.idl:39
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HighlightsFromPointOptions",
    .name = "HighlightsFromPointOptions",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "css-highlight-api.idl",
    .source_line = 39,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/HighlightsFromPointOptions/dictionary-member/shadowRoots/5e5473d376ebe4dd75109170", .name = "shadowRoots", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"shadowRoots\",\"static\":false,\"special\":[],\"type\":\"sequence<ShadowRoot>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "ShadowRoot", .name = "ShadowRoot", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "css-highlight-api.idl", .source_line = 40, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
