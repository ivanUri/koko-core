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
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "AlgorithmIdentifier", .name = "AlgorithmIdentifier", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
