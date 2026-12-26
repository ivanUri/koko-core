// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: observable.idl:44
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/ObservableInspectorUnion",
    .name = "ObservableInspectorUnion",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "observable.idl",
    .source_line = 44,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .callback, .native_kind = .callback, .idl = "ObservableSubscriptionCallback", .name = "ObservableSubscriptionCallback", .nullable = false }, .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "ObservableInspector", .name = "ObservableInspector", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
