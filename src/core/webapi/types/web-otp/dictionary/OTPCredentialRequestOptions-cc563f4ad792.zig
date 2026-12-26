// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-otp.idl:15
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/OTPCredentialRequestOptions",
    .name = "OTPCredentialRequestOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-otp.idl",
    .source_line = 15,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/OTPCredentialRequestOptions/dictionary-member/transport/7e2570a2fdaf382bf6d86072", .name = "transport", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"transport\",\"static\":false,\"special\":[],\"type\":\"sequence<OTPCredentialTransportType>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{.{ .id = "webref/enum/OTPCredentialTransportType", .kind = .@"enum", .native_kind = .@"enum", .idl = "OTPCredentialTransportType", .name = "OTPCredentialTransportType", .nullable = false }} }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "web-otp.idl", .source_line = 16, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
