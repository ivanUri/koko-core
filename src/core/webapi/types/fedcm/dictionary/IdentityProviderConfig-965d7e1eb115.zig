// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fedcm.idl:56
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/IdentityProviderConfig",
    .name = "IdentityProviderConfig",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "fedcm.idl",
    .source_line = 56,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/IdentityProviderConfig/dictionary-member/clientId/de15d22affb66295a041165d", .name = "clientId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"clientId\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 58, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IdentityProviderConfig/dictionary-member/configURL/c255b80c04ff2d2f2a1e90f8", .name = "configURL", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"configURL\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fedcm.idl", .source_line = 57, .structural_status = .integrated }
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
