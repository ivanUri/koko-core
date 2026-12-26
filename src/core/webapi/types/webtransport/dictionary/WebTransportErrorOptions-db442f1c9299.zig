// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webtransport.idl:176
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/WebTransportErrorOptions",
    .name = "WebTransportErrorOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webtransport.idl",
    .source_line = 176,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/WebTransportErrorOptions/dictionary-member/source/67583448df47d2224cd0a48c", .name = "source", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"source\",\"static\":false,\"special\":[],\"type\":\"WebTransportErrorSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/WebTransportErrorSource", .kind = .@"enum", .native_kind = .@"enum", .idl = "WebTransportErrorSource", .name = "WebTransportErrorSource", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"stream\"", .source_file = "webtransport.idl", .source_line = 177, .structural_status = .integrated }, structural.Member{ .id = "dictionary/WebTransportErrorOptions/dictionary-member/streamErrorCode/397213e4510d497abc2d5de3", .name = "streamErrorCode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"streamErrorCode\",\"static\":false,\"special\":[],\"type\":\"unsigned long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "webtransport.idl", .source_line = 178, .structural_status = .integrated } },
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
