// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webauthn.idl:361
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AuthenticationExtensionsPRFValuesJSON",
    .name = "AuthenticationExtensionsPRFValuesJSON",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webauthn.idl",
    .source_line = 361,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/AuthenticationExtensionsPRFValuesJSON/dictionary-member/first/9ef03bf3d525a10d6d5ce4e8", .name = "first", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"first\",\"static\":false,\"special\":[],\"type\":\"Base64URLString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "Base64URLString", .name = "Base64URLString", .nullable = false, .target = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 362, .structural_status = .integrated },
        .{ .id = "dictionary/AuthenticationExtensionsPRFValuesJSON/dictionary-member/second/2361c6d3fab5e310471960e6", .name = "second", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"second\",\"static\":false,\"special\":[],\"type\":\"Base64URLString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "Base64URLString", .name = "Base64URLString", .nullable = false, .target = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 363, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
