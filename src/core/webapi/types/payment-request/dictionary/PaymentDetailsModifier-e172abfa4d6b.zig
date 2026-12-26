// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: payment-request.idl:59
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PaymentDetailsModifier",
    .name = "PaymentDetailsModifier",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "payment-request.idl",
    .source_line = 59,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PaymentDetailsModifier/dictionary-member/additionalDisplayItems/85490614bf963f4896ff939e", .name = "additionalDisplayItems", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"additionalDisplayItems\",\"static\":false,\"special\":[],\"type\":\"sequence<PaymentItem>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/PaymentItem", .kind = .dictionary, .native_kind = .dictionary, .idl = "PaymentItem", .name = "PaymentItem", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 62, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentDetailsModifier/dictionary-member/data/0a0aefb5e60282c9eb003100", .name = "data", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 63, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentDetailsModifier/dictionary-member/supportedMethods/ec263f529c13b4b53c9b8316", .name = "supportedMethods", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"supportedMethods\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 60, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentDetailsModifier/dictionary-member/total/baee3a45710610b9571dd332", .name = "total", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"total\",\"static\":false,\"special\":[],\"type\":\"PaymentItem\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/PaymentItem", .kind = .dictionary, .native_kind = .dictionary, .idl = "PaymentItem", .name = "PaymentItem", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 61, .structural_status = .integrated }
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
