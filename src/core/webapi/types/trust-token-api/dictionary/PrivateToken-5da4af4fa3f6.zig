// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: trust-token-api.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PrivateToken",
    .name = "PrivateToken",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "trust-token-api.idl",
    .source_line = 12,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PrivateToken/dictionary-member/issuers/e7fda9ad76bfc2303f65ced4", .name = "issuers", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"issuers\",\"static\":false,\"special\":[],\"type\":\"sequence<USVString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "trust-token-api.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PrivateToken/dictionary-member/operation/9e50fa21d0e360543be1f836", .name = "operation", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"operation\",\"static\":false,\"special\":[],\"type\":\"OperationType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/OperationType", .kind = .enum, .native_kind = .enum, .idl = "OperationType", .name = "OperationType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "trust-token-api.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PrivateToken/dictionary-member/refreshPolicy/8a43be32e178e9366bf9b4dd", .name = "refreshPolicy", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"refreshPolicy\",\"static\":false,\"special\":[],\"type\":\"RefreshPolicy\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/RefreshPolicy", .kind = .enum, .native_kind = .enum, .idl = "RefreshPolicy", .name = "RefreshPolicy", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"none\"", .source_file = "trust-token-api.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PrivateToken/dictionary-member/version/920d6ceb543da5dbfd7ebda5", .name = "version", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"version\",\"static\":false,\"special\":[],\"type\":\"TokenVersion\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/TokenVersion", .kind = .enum, .native_kind = .enum, .idl = "TokenVersion", .name = "TokenVersion", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "trust-token-api.idl", .source_line = 13, .structural_status = .integrated }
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
