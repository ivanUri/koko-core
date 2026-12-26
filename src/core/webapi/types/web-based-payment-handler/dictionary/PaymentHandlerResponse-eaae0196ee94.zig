// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-based-payment-handler.idl:75
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PaymentHandlerResponse",
    .name = "PaymentHandlerResponse",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-based-payment-handler.idl",
    .source_line = 75,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PaymentHandlerResponse/dictionary-member/details/35c3a5f8eb319b0a5b7a641d", .name = "details", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"details\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-based-payment-handler.idl", .source_line = 77, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentHandlerResponse/dictionary-member/methodName/fe7083ca8b3c71ea6b994955", .name = "methodName", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"methodName\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-based-payment-handler.idl", .source_line = 76, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentHandlerResponse/dictionary-member/payerEmail/649c6c964f2ae04e83628db2", .name = "payerEmail", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"payerEmail\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-based-payment-handler.idl", .source_line = 79, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentHandlerResponse/dictionary-member/payerName/4566d74326eb84f9c9ff87e1", .name = "payerName", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"payerName\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-based-payment-handler.idl", .source_line = 78, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentHandlerResponse/dictionary-member/payerPhone/c63aac4dcf8e1601f03b5dcb", .name = "payerPhone", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"payerPhone\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-based-payment-handler.idl", .source_line = 80, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentHandlerResponse/dictionary-member/shippingAddress/808ce5b527682e381f41735b", .name = "shippingAddress", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"shippingAddress\",\"static\":false,\"special\":[],\"type\":\"AddressInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/AddressInit", .kind = .external, .native_kind = .reference, .idl = "AddressInit", .name = "AddressInit", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-based-payment-handler.idl", .source_line = 81, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentHandlerResponse/dictionary-member/shippingOption/8ae4ada06e810a43a7d44e36", .name = "shippingOption", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"shippingOption\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-based-payment-handler.idl", .source_line = 82, .structural_status = .integrated }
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
