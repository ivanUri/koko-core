// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-nav.idl:26
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SpatialNavigationSearchOptions",
    .name = "SpatialNavigationSearchOptions",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "css-nav.idl",
    .source_line = 26,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/SpatialNavigationSearchOptions/dictionary-member/candidates/18159941be5a472e32e5482f", .name = "candidates", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"candidates\",\"static\":false,\"special\":[],\"type\":\"sequence<Node>?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = true, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-nav.idl", .source_line = 27, .structural_status = .integrated },
        .{ .id = "dictionary/SpatialNavigationSearchOptions/dictionary-member/container/1f732bbde0d28dba47b2ea47", .name = "container", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"container\",\"static\":false,\"special\":[],\"type\":\"Node?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-nav.idl", .source_line = 28, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
