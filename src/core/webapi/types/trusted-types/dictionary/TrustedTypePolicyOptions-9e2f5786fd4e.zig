// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: trusted-types.idl:57
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/TrustedTypePolicyOptions",
    .name = "TrustedTypePolicyOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "trusted-types.idl",
    .source_line = 57,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/TrustedTypePolicyOptions/dictionary-member/createHTML/8af0fb8a79158de09e1717b7", .name = "createHTML", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"createHTML\",\"static\":false,\"special\":[],\"type\":\"CreateHTMLCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/CreateHTMLCallback", .kind = .callback, .native_kind = .callback, .idl = "CreateHTMLCallback", .name = "CreateHTMLCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "trusted-types.idl", .source_line = 58, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TrustedTypePolicyOptions/dictionary-member/createParserOptions/5b8b3be0ec8ef25e5a3efc40", .name = "createParserOptions", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"createParserOptions\",\"static\":false,\"special\":[],\"type\":\"CreateParserOptionsCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/CreateParserOptionsCallback", .kind = .callback, .native_kind = .callback, .idl = "CreateParserOptionsCallback", .name = "CreateParserOptionsCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "trusted-types.idl", .source_line = 61, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TrustedTypePolicyOptions/dictionary-member/createScript/40e3411cfe7daa47ab462fe0", .name = "createScript", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"createScript\",\"static\":false,\"special\":[],\"type\":\"CreateScriptCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/CreateScriptCallback", .kind = .callback, .native_kind = .callback, .idl = "CreateScriptCallback", .name = "CreateScriptCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "trusted-types.idl", .source_line = 59, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TrustedTypePolicyOptions/dictionary-member/createScriptURL/99157bf537a26621179e6fe1", .name = "createScriptURL", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"createScriptURL\",\"static\":false,\"special\":[],\"type\":\"CreateScriptURLCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/CreateScriptURLCallback", .kind = .callback, .native_kind = .callback, .idl = "CreateScriptURLCallback", .name = "CreateScriptURLCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "trusted-types.idl", .source_line = 60, .structural_status = .integrated }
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
