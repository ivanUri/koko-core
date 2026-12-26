// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: trusted-types.idl:68
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/TrustedType",
    .name = "TrustedType",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "trusted-types.idl",
    .source_line = 68,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "TrustedHTML", .name = "TrustedHTML", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "TrustedScript", .name = "TrustedScript", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "TrustedScriptURL", .name = "TrustedScriptURL", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
