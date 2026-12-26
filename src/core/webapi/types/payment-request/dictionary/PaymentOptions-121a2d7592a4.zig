// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: payment-request.idl:72
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PaymentOptions",
    .name = "PaymentOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "payment-request.idl",
    .source_line = 72,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PaymentOptions/dictionary-member/requestBillingAddress/5d2dd08bad422b8e50aff90f", .name = "requestBillingAddress", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"requestBillingAddress\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "payment-request.idl", .source_line = 74, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentOptions/dictionary-member/requestPayerEmail/febbf9d07d6cdd3d57797d31", .name = "requestPayerEmail", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"requestPayerEmail\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "payment-request.idl", .source_line = 75, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentOptions/dictionary-member/requestPayerName/4a3c64eaa5d0e1b0585096cf", .name = "requestPayerName", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"requestPayerName\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "payment-request.idl", .source_line = 73, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentOptions/dictionary-member/requestPayerPhone/9f5511353c937c3b69fa9bac", .name = "requestPayerPhone", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"requestPayerPhone\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "payment-request.idl", .source_line = 76, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentOptions/dictionary-member/requestShipping/27c34f74faa074f186dc5f5c", .name = "requestShipping", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"requestShipping\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "payment-request.idl", .source_line = 77, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentOptions/dictionary-member/shippingType/52ca010ed44ce8abae10e611", .name = "shippingType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"shippingType\",\"static\":false,\"special\":[],\"type\":\"PaymentShippingType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/PaymentShippingType", .kind = .enum, .native_kind = .enum, .idl = "PaymentShippingType", .name = "PaymentShippingType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"shipping\"", .source_file = "payment-request.idl", .source_line = 78, .structural_status = .integrated }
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
