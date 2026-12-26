// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: payment-request.idl:128
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PaymentValidationErrors",
    .name = "PaymentValidationErrors",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "payment-request.idl",
    .source_line = 128,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/PaymentValidationErrors/dictionary-member/error/4ee846e3f378f820c897f6ae", .name = "error", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"error\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 131, .structural_status = .integrated },
        .{ .id = "dictionary/PaymentValidationErrors/dictionary-member/payer/c650e4d267720d8360f2cc7f", .name = "payer", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"payer\",\"static\":false,\"special\":[],\"type\":\"PayerErrors\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "PayerErrors", .name = "PayerErrors", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 129, .structural_status = .integrated },
        .{ .id = "dictionary/PaymentValidationErrors/dictionary-member/paymentMethod/7741f74ee2f1cd6a566c9955", .name = "paymentMethod", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"paymentMethod\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 132, .structural_status = .integrated },
        .{ .id = "dictionary/PaymentValidationErrors/dictionary-member/shippingAddress/808ce5b527682e381f41735b", .name = "shippingAddress", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"shippingAddress\",\"static\":false,\"special\":[],\"type\":\"AddressErrors\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "AddressErrors", .name = "AddressErrors", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 130, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
