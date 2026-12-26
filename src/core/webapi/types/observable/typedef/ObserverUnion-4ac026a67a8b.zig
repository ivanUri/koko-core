// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: observable.idl:43
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/ObserverUnion",
    .name = "ObserverUnion",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "observable.idl",
    .source_line = 43,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/8df08014ed8898a76b78d377", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/callback/ObservableSubscriptionCallback", .kind = .callback, .native_kind = .callback, .idl = "ObservableSubscriptionCallback", .name = "ObservableSubscriptionCallback", .nullable = false }, .{ .id = "webref/dictionary/SubscriptionObserver", .kind = .dictionary, .native_kind = .dictionary, .idl = "SubscriptionObserver", .name = "SubscriptionObserver", .nullable = false } } },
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
