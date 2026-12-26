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
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/1b8cff29f727d67f396dc402", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/callback/ObservableSubscriptionCallback", .kind = .callback, .native_kind = .callback, .idl = "ObservableSubscriptionCallback", .name = "ObservableSubscriptionCallback", .nullable = false }, .{ .id = "webref/dictionary/ObservableInspector", .kind = .dictionary, .native_kind = .dictionary, .idl = "ObservableInspector", .name = "ObservableInspector", .nullable = false } } },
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
