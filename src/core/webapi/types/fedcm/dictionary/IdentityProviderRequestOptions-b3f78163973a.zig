// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fedcm.idl:61
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/IdentityProviderRequestOptions",
    .name = "IdentityProviderRequestOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "fedcm.idl",
    .source_line = 61,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "IdentityProviderConfig",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/IdentityProviderRequestOptions/dictionary-member/domainHint/f96613ab9a8b478d1b4b5807", .name = "domainHint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"domainHint\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 63, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IdentityProviderRequestOptions/dictionary-member/fields/b732cdf04ab6bdd6815e30d6", .name = "fields", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"fields\",\"static\":false,\"special\":[],\"type\":\"sequence<USVString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 64, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IdentityProviderRequestOptions/dictionary-member/loginHint/c73b3bb7e454172046231a70", .name = "loginHint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"loginHint\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 62, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IdentityProviderRequestOptions/dictionary-member/params/c782090277903d97712b8932", .name = "params", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"params\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 65, .structural_status = .integrated }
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
