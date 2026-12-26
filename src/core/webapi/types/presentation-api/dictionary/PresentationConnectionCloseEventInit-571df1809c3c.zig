// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: presentation-api.idl:81
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PresentationConnectionCloseEventInit",
    .name = "PresentationConnectionCloseEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "presentation-api.idl",
    .source_line = 81,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/PresentationConnectionCloseEventInit/dictionary-member/message/319505ab241b27cf281b6f52", .name = "message", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"message\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "presentation-api.idl", .source_line = 83, .structural_status = .integrated }, structural.Member{ .id = "dictionary/PresentationConnectionCloseEventInit/dictionary-member/reason/f40036c85920c179737f1922", .name = "reason", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"reason\",\"static\":false,\"special\":[],\"type\":\"PresentationConnectionCloseReason\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/PresentationConnectionCloseReason", .kind = .@"enum", .native_kind = .@"enum", .idl = "PresentationConnectionCloseReason", .name = "PresentationConnectionCloseReason", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "presentation-api.idl", .source_line = 82, .structural_status = .integrated } },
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
