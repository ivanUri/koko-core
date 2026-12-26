// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: json-ld-api.idl:92
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/LoadDocumentOptions",
    .name = "LoadDocumentOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "json-ld-api.idl",
    .source_line = 92,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/LoadDocumentOptions/dictionary-member/extractAllScripts/995b80fed6ca2b94882389a8", .name = "extractAllScripts", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"extractAllScripts\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "json-ld-api.idl", .source_line = 93, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LoadDocumentOptions/dictionary-member/profile/955ba97ecb07f4ffa2763d9f", .name = "profile", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"profile\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "json-ld-api.idl", .source_line = 94, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LoadDocumentOptions/operation/anonymous/1541cade2130bc66ad65b4ac", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(USVString or sequence<USVString>)requestProfile=\",\"returnType\":\"(USVString or sequence<USVString>)requestProfile=\",\"arguments\":[{\"type\":\"USVString or sequence<USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(USVString or sequence<USVString>)requestProfile=", .kind = .external, .native_kind = .reference, .idl = "(USVString or sequence<USVString>)requestProfile=", .name = "(USVString or sequence<USVString>)requestProfile=", .nullable = false }, .return_type = .{ .id = "external/(USVString or sequence<USVString>)requestProfile=", .kind = .external, .native_kind = .reference, .idl = "(USVString or sequence<USVString>)requestProfile=", .name = "(USVString or sequence<USVString>)requestProfile=", .nullable = false }, .arguments = &.{ .{ .name = ">", .type = .{ .id = "external/USVString or sequence<USVString", .kind = .external, .native_kind = .reference, .idl = "USVString or sequence<USVString", .name = "USVString or sequence<USVString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "json-ld-api.idl", .source_line = 95, .structural_status = .integrated }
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
