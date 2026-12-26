// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: secure-payment-confirmation.idl:77
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CollectedClientAdditionalPaymentData",
    .name = "CollectedClientAdditionalPaymentData",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "secure-payment-confirmation.idl",
    .source_line = 77,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/CollectedClientAdditionalPaymentData/dictionary-member/browserBoundPublicKey/ba5c8756c7a7c5836b17e3f7", .name = "browserBoundPublicKey", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"browserBoundPublicKey\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "secure-payment-confirmation.idl", .source_line = 85, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CollectedClientAdditionalPaymentData/dictionary-member/instrument/c61bc18eaec717fdf1763f02", .name = "instrument", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"instrument\",\"static\":false,\"special\":[],\"type\":\"PaymentCredentialInstrument\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/PaymentCredentialInstrument", .kind = .dictionary, .native_kind = .dictionary, .idl = "PaymentCredentialInstrument", .name = "PaymentCredentialInstrument", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "secure-payment-confirmation.idl", .source_line = 84, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CollectedClientAdditionalPaymentData/dictionary-member/payeeName/e6afa5baaaa2cc6767a115bc", .name = "payeeName", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"payeeName\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "secure-payment-confirmation.idl", .source_line = 80, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CollectedClientAdditionalPaymentData/dictionary-member/payeeOrigin/c2a2a354c59260df0223a2b2", .name = "payeeOrigin", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"payeeOrigin\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "secure-payment-confirmation.idl", .source_line = 81, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CollectedClientAdditionalPaymentData/dictionary-member/paymentEntitiesLogos/d526999f3fb165306e216313", .name = "paymentEntitiesLogos", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"paymentEntitiesLogos\",\"static\":false,\"special\":[],\"type\":\"sequence<PaymentEntityLogo>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/PaymentEntityLogo", .kind = .dictionary, .native_kind = .dictionary, .idl = "PaymentEntityLogo", .name = "PaymentEntityLogo", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "secure-payment-confirmation.idl", .source_line = 82, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CollectedClientAdditionalPaymentData/dictionary-member/rpId/83e7ca3f8ca1db9d39c361df", .name = "rpId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rpId\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "secure-payment-confirmation.idl", .source_line = 78, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CollectedClientAdditionalPaymentData/dictionary-member/topOrigin/af904d3583596b93798aee95", .name = "topOrigin", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"topOrigin\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "secure-payment-confirmation.idl", .source_line = 79, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CollectedClientAdditionalPaymentData/dictionary-member/total/baee3a45710610b9571dd332", .name = "total", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"total\",\"static\":false,\"special\":[],\"type\":\"PaymentCurrencyAmount\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/PaymentCurrencyAmount", .kind = .dictionary, .native_kind = .dictionary, .idl = "PaymentCurrencyAmount", .name = "PaymentCurrencyAmount", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "secure-payment-confirmation.idl", .source_line = 83, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
