// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1655
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/callback/CustomElementConstructor",
    .name = "CustomElementConstructor",
    .kind = .callback,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1655,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "webref/interface/HTMLElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLElement", .name = "HTMLElement", .nullable = false },
    .values = &.{},
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .callback,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
