// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-based-payment-handler.idl:37
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PaymentRequestDetailsUpdate",
    .name = "PaymentRequestDetailsUpdate",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-based-payment-handler.idl",
    .source_line = 37,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PaymentRequestDetailsUpdate/dictionary-member/error/4ee846e3f378f820c897f6ae", .name = "error", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"error\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-based-payment-handler.idl", .source_line = 38, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentRequestDetailsUpdate/dictionary-member/modifiers/8fd05212dcaf67c2ff79165c", .name = "modifiers", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"modifiers\",\"static\":false,\"special\":[],\"type\":\"sequence<PaymentDetailsModifier>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/PaymentDetailsModifier", .kind = .dictionary, .native_kind = .dictionary, .idl = "PaymentDetailsModifier", .name = "PaymentDetailsModifier", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-based-payment-handler.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentRequestDetailsUpdate/dictionary-member/paymentMethodErrors/a268c6ba93cb5e2197b55cdc", .name = "paymentMethodErrors", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"paymentMethodErrors\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-based-payment-handler.idl", .source_line = 42, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentRequestDetailsUpdate/dictionary-member/shippingAddressErrors/b62198983659daaa268a8912", .name = "shippingAddressErrors", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"shippingAddressErrors\",\"static\":false,\"special\":[],\"type\":\"AddressErrors\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/AddressErrors", .kind = .dictionary, .native_kind = .dictionary, .idl = "AddressErrors", .name = "AddressErrors", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-based-payment-handler.idl", .source_line = 43, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentRequestDetailsUpdate/dictionary-member/shippingOptions/c958bbc6fdc4db5dd9063a91", .name = "shippingOptions", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"shippingOptions\",\"static\":false,\"special\":[],\"type\":\"sequence<PaymentShippingOption>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/PaymentShippingOption", .kind = .dictionary, .native_kind = .dictionary, .idl = "PaymentShippingOption", .name = "PaymentShippingOption", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-based-payment-handler.idl", .source_line = 41, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentRequestDetailsUpdate/dictionary-member/total/baee3a45710610b9571dd332", .name = "total", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"total\",\"static\":false,\"special\":[],\"type\":\"PaymentCurrencyAmount\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/PaymentCurrencyAmount", .kind = .dictionary, .native_kind = .dictionary, .idl = "PaymentCurrencyAmount", .name = "PaymentCurrencyAmount", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-based-payment-handler.idl", .source_line = 39, .structural_status = .integrated }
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
