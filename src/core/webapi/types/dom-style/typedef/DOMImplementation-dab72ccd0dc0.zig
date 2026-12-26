// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: DOM-Style.idl:713
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/DOMImplementation",
    .name = "DOMImplementation",
    .kind = .typedef,
    .specification = "DOM",
    .source_file = "DOM-Style.idl",
    .source_line = 713,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "external/dom : : DOMImplementation", .kind = .external, .native_kind = .reference, .idl = "dom : : DOMImplementation", .name = "dom : : DOMImplementation", .nullable = false },
    .values = &.{},
    .members = &.{},
    .owner = "src/core/webapi/modules/dom/DOMImplementation.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .typedef,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
