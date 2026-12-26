// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cssom-view.idl:209
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/GeometryNode",
    .name = "GeometryNode",
    .kind = .typedef,
    .specification = "CSSOM",
    .source_file = "cssom-view.idl",
    .source_line = 209,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "Text", .name = "Text", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "CSSPseudoElement", .name = "CSSPseudoElement", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "Document", .name = "Document", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
