// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: secure-payment-confirmation.idl:73
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CollectedClientPaymentData",
    .name = "CollectedClientPaymentData",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "secure-payment-confirmation.idl",
    .source_line = 73,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "CollectedClientData",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/CollectedClientPaymentData/operation/required/85ccc7d7417be87c4a1e9bbc", .name = "required", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"required\",\"static\":false,\"special\":[],\"type\":\"\",\"returnType\":\"\",\"arguments\":[{\"type\":\"CollectedClientAdditionalPaymentData or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "CollectedClientAdditionalPaymentRegistrationData", .type = .{ .kind = .external, .native_kind = .reference, .idl = "CollectedClientAdditionalPaymentData or", .name = "CollectedClientAdditionalPaymentData or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "secure-payment-confirmation.idl", .source_line = 74, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
