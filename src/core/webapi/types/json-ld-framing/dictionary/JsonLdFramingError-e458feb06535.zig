// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: json-ld-framing.idl:14
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/JsonLdFramingError",
    .name = "JsonLdFramingError",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "json-ld-framing.idl",
    .source_line = 14,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/JsonLdFramingError/dictionary-member/code/b059749765b6e83113ea1ec3", .name = "code", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"code\",\"static\":false,\"special\":[],\"type\":\"JsonLdFramingErrorCode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/JsonLdFramingErrorCode", .kind = .@"enum", .native_kind = .@"enum", .idl = "JsonLdFramingErrorCode", .name = "JsonLdFramingErrorCode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "json-ld-framing.idl", .source_line = 15, .structural_status = .integrated }, structural.Member{ .id = "dictionary/JsonLdFramingError/dictionary-member/message/319505ab241b27cf281b6f52", .name = "message", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"message\",\"static\":false,\"special\":[],\"type\":\"USVString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "json-ld-framing.idl", .source_line = 16, .structural_status = .integrated } },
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
