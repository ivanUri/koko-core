// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: connection-allowlists.idl:8
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ConnectionAllowlistViolationReport",
    .name = "ConnectionAllowlistViolationReport",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "connection-allowlists.idl",
    .source_line = 8,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "ReportBody",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ConnectionAllowlistViolationReport/dictionary-member/allowlist/919d652d5c97f22e4aa8940b", .name = "allowlist", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"allowlist\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "connection-allowlists.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ConnectionAllowlistViolationReport/dictionary-member/connection/afa43fafe97dbbcb0c90ac77", .name = "connection", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"connection\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "connection-allowlists.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ConnectionAllowlistViolationReport/dictionary-member/disposition/055fe3c6a12f7dda4fece361", .name = "disposition", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"disposition\",\"static\":false,\"special\":[],\"type\":\"ConnectionAllowlistDisposition\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ConnectionAllowlistDisposition", .kind = .enum, .native_kind = .enum, .idl = "ConnectionAllowlistDisposition", .name = "ConnectionAllowlistDisposition", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "connection-allowlists.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ConnectionAllowlistViolationReport/dictionary-member/url/4b35051d7e6fe4ac07777372", .name = "url", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"url\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "connection-allowlists.idl", .source_line = 9, .structural_status = .integrated }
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
