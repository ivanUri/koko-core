// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: DOM-Style.idl:712
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/Element",
    .name = "Element",
    .kind = .typedef,
    .specification = "DOM",
    .source_file = "DOM-Style.idl",
    .source_line = 712,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .external, .native_kind = .reference, .idl = "dom : : Element", .name = "dom : : Element", .nullable = false },
    .values = &.{  },
    .members = &.{},
    .owner = "src/core/webapi/modules/dom/Element.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
