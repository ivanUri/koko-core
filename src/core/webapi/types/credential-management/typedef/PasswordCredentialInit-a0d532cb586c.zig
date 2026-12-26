// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: credential-management.idl:77
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/PasswordCredentialInit",
    .name = "PasswordCredentialInit",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "credential-management.idl",
    .source_line = 77,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/b43b511d4c686aa35b09e72e", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/PasswordCredentialData", .kind = .dictionary, .native_kind = .dictionary, .idl = "PasswordCredentialData", .name = "PasswordCredentialData", .nullable = false }, .{ .id = "webref/interface/HTMLFormElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLFormElement", .name = "HTMLFormElement", .nullable = false } } },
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
