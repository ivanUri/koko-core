// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: json-ld-api.idl:87
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/callback/LoadDocumentCallback",
    .name = "LoadDocumentCallback",
    .kind = .callback,
    .specification = "OTHER",
    .source_file = "json-ld-api.idl",
    .source_line = 87,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{.{ .id = "webref/interface/RemoteDocument", .kind = .interface, .native_kind = .reference, .idl = "RemoteDocument", .name = "RemoteDocument", .nullable = false }} },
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
