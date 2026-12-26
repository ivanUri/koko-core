// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-identity.idl:16
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCIdentityProvider",
    .name = "RTCIdentityProvider",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-identity.idl",
    .source_line = 16,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCIdentityProvider/dictionary-member/generateAssertion/31ded550232b31c97c32b39b", .name = "generateAssertion", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"generateAssertion\",\"static\":false,\"special\":[],\"type\":\"GenerateAssertionCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/callback/GenerateAssertionCallback", .kind = .callback, .native_kind = .callback, .idl = "GenerateAssertionCallback", .name = "GenerateAssertionCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-identity.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCIdentityProvider/dictionary-member/validateAssertion/a82c637034f53742ac0dc133", .name = "validateAssertion", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"validateAssertion\",\"static\":false,\"special\":[],\"type\":\"ValidateAssertionCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/callback/ValidateAssertionCallback", .kind = .callback, .native_kind = .callback, .idl = "ValidateAssertionCallback", .name = "ValidateAssertionCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-identity.idl", .source_line = 18, .structural_status = .integrated }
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
