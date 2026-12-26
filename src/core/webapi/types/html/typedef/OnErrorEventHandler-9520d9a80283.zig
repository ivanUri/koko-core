// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2241
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/OnErrorEventHandler",
    .name = "OnErrorEventHandler",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2241,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "webref/callback/OnErrorEventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "OnErrorEventHandlerNonNull", .name = "OnErrorEventHandlerNonNull", .nullable = true },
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
    .kind = .typedef,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
