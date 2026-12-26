// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: payment-request.idl:81
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PaymentItem",
    .name = "PaymentItem",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "payment-request.idl",
    .source_line = 81,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PaymentItem/dictionary-member/amount/d3d1ab2d8151adaad8c3f270", .name = "amount", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"amount\",\"static\":false,\"special\":[],\"type\":\"PaymentCurrencyAmount\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/PaymentCurrencyAmount", .kind = .dictionary, .native_kind = .dictionary, .idl = "PaymentCurrencyAmount", .name = "PaymentCurrencyAmount", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 83, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentItem/dictionary-member/label/ec85d14b68facc9a28c040f2", .name = "label", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"label\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 82, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentItem/dictionary-member/pending/7cfebf3f487d214cd44932f6", .name = "pending", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"pending\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "payment-request.idl", .source_line = 84, .structural_status = .integrated }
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
