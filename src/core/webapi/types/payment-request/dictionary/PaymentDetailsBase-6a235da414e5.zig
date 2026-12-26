// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: payment-request.idl:40
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PaymentDetailsBase",
    .name = "PaymentDetailsBase",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "payment-request.idl",
    .source_line = 40,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PaymentDetailsBase/dictionary-member/displayItems/40c7cbb590fd3372427de014", .name = "displayItems", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"displayItems\",\"static\":false,\"special\":[],\"type\":\"sequence<PaymentItem>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/PaymentItem", .kind = .dictionary, .native_kind = .dictionary, .idl = "PaymentItem", .name = "PaymentItem", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 41, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentDetailsBase/dictionary-member/modifiers/8fd05212dcaf67c2ff79165c", .name = "modifiers", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"modifiers\",\"static\":false,\"special\":[],\"type\":\"sequence<PaymentDetailsModifier>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/PaymentDetailsModifier", .kind = .dictionary, .native_kind = .dictionary, .idl = "PaymentDetailsModifier", .name = "PaymentDetailsModifier", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 43, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentDetailsBase/dictionary-member/shippingOptions/c958bbc6fdc4db5dd9063a91", .name = "shippingOptions", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"shippingOptions\",\"static\":false,\"special\":[],\"type\":\"sequence<PaymentShippingOption>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/PaymentShippingOption", .kind = .dictionary, .native_kind = .dictionary, .idl = "PaymentShippingOption", .name = "PaymentShippingOption", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "payment-request.idl", .source_line = 42, .structural_status = .integrated }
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
