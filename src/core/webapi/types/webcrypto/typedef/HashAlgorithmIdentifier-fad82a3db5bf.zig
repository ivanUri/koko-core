// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcrypto.idl:19
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/HashAlgorithmIdentifier",
    .name = "HashAlgorithmIdentifier",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "webcrypto.idl",
    .source_line = 19,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "webref/typedef/AlgorithmIdentifier", .kind = .typedef, .native_kind = .typedef, .idl = "AlgorithmIdentifier", .name = "AlgorithmIdentifier", .nullable = false, .target = &.{ .id = "union/65d0e70a393a38456557a96d", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } },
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
