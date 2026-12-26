// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: secure-payment-confirmation.idl:65
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AuthenticationExtensionsPaymentOutputs",
    .name = "AuthenticationExtensionsPaymentOutputs",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "secure-payment-confirmation.idl",
    .source_line = 65,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/AuthenticationExtensionsPaymentOutputs/dictionary-member/browserBoundSignature/75b30016816c1521a8f23fac", .name = "browserBoundSignature", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"browserBoundSignature\",\"static\":false,\"special\":[],\"type\":\"BrowserBoundSignature\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/BrowserBoundSignature", .kind = .dictionary, .native_kind = .dictionary, .idl = "BrowserBoundSignature", .name = "BrowserBoundSignature", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "secure-payment-confirmation.idl", .source_line = 66, .structural_status = .integrated }},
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
