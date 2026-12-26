// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: payment-request.idl:46
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PaymentDetailsInit",
    .name = "PaymentDetailsInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "payment-request.idl",
    .source_line = 46,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "PaymentDetailsBase",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/PaymentDetailsInit/dictionary-member/id/ea5f400ac4b65e2542b71ef6", .name = "id", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 47, .structural_status = .integrated },
        .{ .id = "dictionary/PaymentDetailsInit/dictionary-member/total/baee3a45710610b9571dd332", .name = "total", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"total\",\"static\":false,\"special\":[],\"type\":\"PaymentItem\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "PaymentItem", .name = "PaymentItem", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 48, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
