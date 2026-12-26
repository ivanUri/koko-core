// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: credential-management.idl:59
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PasswordCredential",
    .name = "PasswordCredential",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "credential-management.idl",
    .source_line = 59,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "Credential",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PasswordCredential/attribute/iconURL/eac77f5a2e19304efd1dd922", .name = "iconURL", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"iconURL\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "credential-management.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "PasswordCredential/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "credential-management.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "PasswordCredential/attribute/password/be204594dc269d9935ed74a1", .name = "password", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"password\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "credential-management.idl", .source_line = 62, .structural_status = .integrated },
        structural.Member{ .id = "PasswordCredential/constructor/constructor/0db7a0d9a36756feecfdcf56", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"PasswordCredentialData\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "data", .type = .{ .id = "webref/dictionary/PasswordCredentialData", .kind = .dictionary, .native_kind = .dictionary, .idl = "PasswordCredentialData", .name = "PasswordCredentialData", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "credential-management.idl", .source_line = 61, .structural_status = .integrated },
        structural.Member{ .id = "PasswordCredential/constructor/constructor/59a452d5a532077a7c7e06a2", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"HTMLFormElement\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "form", .type = .{ .id = "webref/interface/HTMLFormElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLFormElement", .name = "HTMLFormElement", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "credential-management.idl", .source_line = 60, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/credential-management/credentials_api.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
