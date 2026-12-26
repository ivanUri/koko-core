// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: secure-payment-confirmation.idl:92
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PaymentCredentialInstrument",
    .name = "PaymentCredentialInstrument",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "secure-payment-confirmation.idl",
    .source_line = 92,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PaymentCredentialInstrument/dictionary-member/details/35c3a5f8eb319b0a5b7a641d", .name = "details", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"details\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "secure-payment-confirmation.idl", .source_line = 96, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentCredentialInstrument/dictionary-member/displayName/ffe7c987531b2a0eef260a54", .name = "displayName", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"displayName\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "secure-payment-confirmation.idl", .source_line = 93, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentCredentialInstrument/dictionary-member/icon/79c97a57e11d2260efb0b233", .name = "icon", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"icon\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "secure-payment-confirmation.idl", .source_line = 94, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PaymentCredentialInstrument/dictionary-member/iconMustBeShown/3da580bccbf04e9e1c092256", .name = "iconMustBeShown", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"iconMustBeShown\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "true", .source_file = "secure-payment-confirmation.idl", .source_line = 95, .structural_status = .integrated }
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
