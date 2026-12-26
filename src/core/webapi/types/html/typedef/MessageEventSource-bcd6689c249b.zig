// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2706
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/MessageEventSource",
    .name = "MessageEventSource",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2706,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .external, .native_kind = .reference, .idl = "WindowProxy", .name = "WindowProxy", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "MessagePort", .name = "MessagePort", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "ServiceWorker", .name = "ServiceWorker", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
