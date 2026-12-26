// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: secure-payment-confirmation.idl:88
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CollectedClientAdditionalPaymentRegistrationData",
    .name = "CollectedClientAdditionalPaymentRegistrationData",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "secure-payment-confirmation.idl",
    .source_line = 88,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/CollectedClientAdditionalPaymentRegistrationData/dictionary-member/browserBoundPublicKey/ba5c8756c7a7c5836b17e3f7", .name = "browserBoundPublicKey", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"browserBoundPublicKey\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "secure-payment-confirmation.idl", .source_line = 89, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
