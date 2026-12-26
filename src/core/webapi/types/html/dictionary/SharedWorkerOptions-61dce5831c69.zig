// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2839
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SharedWorkerOptions",
    .name = "SharedWorkerOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2839,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "WorkerOptions",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/SharedWorkerOptions/dictionary-member/extendedLifetime/1b06d26479d89e07639739c6", .name = "extendedLifetime", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"extendedLifetime\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "html.idl", .source_line = 2840, .structural_status = .integrated }, structural.Member{ .id = "dictionary/SharedWorkerOptions/dictionary-member/sameSiteCookies/5b8c8a5607476d874bf96593", .name = "sameSiteCookies", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sameSiteCookies\",\"static\":false,\"special\":[],\"type\":\"SameSiteCookiesType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/SameSiteCookiesType", .kind = .@"enum", .native_kind = .@"enum", .idl = "SameSiteCookiesType", .name = "SameSiteCookiesType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "saa-non-cookie-storage.idl", .source_line = 45, .structural_status = .integrated } },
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
