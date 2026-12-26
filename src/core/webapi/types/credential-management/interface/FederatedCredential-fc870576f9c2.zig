// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: credential-management.idl:85
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/FederatedCredential",
    .name = "FederatedCredential",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "credential-management.idl",
    .source_line = 85,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "Credential",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "FederatedCredential/attribute/iconURL/eac77f5a2e19304efd1dd922", .name = "iconURL", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"iconURL\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "credential-management.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "FederatedCredential/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "credential-management.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "FederatedCredential/attribute/protocol/03a33012296c4403f5ffd756", .name = "protocol", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"protocol\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "credential-management.idl", .source_line = 88, .structural_status = .integrated },
        structural.Member{ .id = "FederatedCredential/attribute/provider/f81d7cd9181eaaee8adf2007", .name = "provider", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"provider\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "credential-management.idl", .source_line = 87, .structural_status = .integrated },
        structural.Member{ .id = "FederatedCredential/constructor/constructor/b054f83728659307c742160f", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"FederatedCredentialInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "data", .type = .{ .id = "webref/dictionary/FederatedCredentialInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "FederatedCredentialInit", .name = "FederatedCredentialInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "credential-management.idl", .source_line = 86, .structural_status = .integrated }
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
