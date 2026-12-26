// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: payment-request.idl:51
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PaymentDetailsUpdate",
    .name = "PaymentDetailsUpdate",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "payment-request.idl",
    .source_line = 51,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "PaymentDetailsBase",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PaymentDetailsUpdate/dictionary-member/error/4ee846e3f378f820c897f6ae", .name = "error", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"error\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 52, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentDetailsUpdate/dictionary-member/payerErrors/37160afb466233ac6bf93aea", .name = "payerErrors", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"payerErrors\",\"static\":false,\"special\":[],\"type\":\"PayerErrors\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/PayerErrors", .kind = .dictionary, .native_kind = .dictionary, .idl = "PayerErrors", .name = "PayerErrors", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 55, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentDetailsUpdate/dictionary-member/paymentMethodErrors/a268c6ba93cb5e2197b55cdc", .name = "paymentMethodErrors", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"paymentMethodErrors\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 56, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentDetailsUpdate/dictionary-member/shippingAddressErrors/b62198983659daaa268a8912", .name = "shippingAddressErrors", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"shippingAddressErrors\",\"static\":false,\"special\":[],\"type\":\"AddressErrors\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/AddressErrors", .kind = .dictionary, .native_kind = .dictionary, .idl = "AddressErrors", .name = "AddressErrors", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 54, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentDetailsUpdate/dictionary-member/total/baee3a45710610b9571dd332", .name = "total", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"total\",\"static\":false,\"special\":[],\"type\":\"PaymentItem\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/PaymentItem", .kind = .dictionary, .native_kind = .dictionary, .idl = "PaymentItem", .name = "PaymentItem", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 53, .structural_status = .integrated }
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
