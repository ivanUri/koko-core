// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-identity.idl:27
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCIdentityAssertionResult",
    .name = "RTCIdentityAssertionResult",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-identity.idl",
    .source_line = 27,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCIdentityAssertionResult/dictionary-member/assertion/f773f8c2f7274a27e748efd4", .name = "assertion", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"assertion\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-identity.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCIdentityAssertionResult/dictionary-member/idp/7f0f9c564c6fbebfc79e3d61", .name = "idp", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"idp\",\"static\":false,\"special\":[],\"type\":\"RTCIdentityProviderDetails\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/RTCIdentityProviderDetails", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCIdentityProviderDetails", .name = "RTCIdentityProviderDetails", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-identity.idl", .source_line = 28, .structural_status = .integrated }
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
