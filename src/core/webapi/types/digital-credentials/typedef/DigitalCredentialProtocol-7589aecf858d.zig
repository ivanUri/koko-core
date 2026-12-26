// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: digital-credentials.idl:32
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/DigitalCredentialProtocol",
    .name = "DigitalCredentialProtocol",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "digital-credentials.idl",
    .source_line = 32,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .enum, .native_kind = .enum, .idl = "DigitalCredentialPresentationProtocol", .name = "DigitalCredentialPresentationProtocol", .nullable = false }, .{ .kind = .enum, .native_kind = .enum, .idl = "DigitalCredentialIssuanceProtocol", .name = "DigitalCredentialIssuanceProtocol", .nullable = false } } },
    .values = &.{  },
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
