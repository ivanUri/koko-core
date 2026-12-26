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
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/f5fb02e5dc6b10b4ec1e9854", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "external/WindowProxy", .kind = .external, .native_kind = .reference, .idl = "WindowProxy", .name = "WindowProxy", .nullable = false }, .{ .id = "webref/interface/MessagePort", .kind = .interface, .native_kind = .reference, .idl = "MessagePort", .name = "MessagePort", .nullable = false }, .{ .id = "webref/interface/ServiceWorker", .kind = .interface, .native_kind = .reference, .idl = "ServiceWorker", .name = "ServiceWorker", .nullable = false } } },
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
