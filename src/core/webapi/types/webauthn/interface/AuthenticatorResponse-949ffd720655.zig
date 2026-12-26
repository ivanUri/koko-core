// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webauthn.idl:156
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/AuthenticatorResponse",
    .name = "AuthenticatorResponse",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webauthn.idl",
    .source_line = 156,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "AuthenticatorResponse/attribute/clientDataJSON/fea55867aaec096c7b1cb4f7", .name = "clientDataJSON", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"clientDataJSON\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 157, .structural_status = .integrated }},
    .owner = "src/core/webapi/modules/credential-management/credentials_api.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
