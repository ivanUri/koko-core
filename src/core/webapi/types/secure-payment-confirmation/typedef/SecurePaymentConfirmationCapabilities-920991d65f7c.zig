// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: secure-payment-confirmation.idl:37
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/SecurePaymentConfirmationCapabilities",
    .name = "SecurePaymentConfirmationCapabilities",
    .kind = .typedef,
    .specification = "OTHER",
    .source_file = "secure-payment-confirmation.idl",
    .source_line = 37,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "generic/record", .kind = .generic, .native_kind = .record, .idl = "record", .name = "record", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false } } },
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
