// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webtransport.idl:135
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/WebTransportSendStreamStats",
    .name = "WebTransportSendStreamStats",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webtransport.idl",
    .source_line = 135,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/WebTransportSendStreamStats/dictionary-member/bytesAcknowledged/4978728ebb76f6c9d9d57e4f", .name = "bytesAcknowledged", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bytesAcknowledged\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 138, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/WebTransportSendStreamStats/dictionary-member/bytesSent/31065fb11c76e57a8fbb09da", .name = "bytesSent", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bytesSent\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 137, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/WebTransportSendStreamStats/dictionary-member/bytesWritten/4f738b6374b343d6b18cfb8c", .name = "bytesWritten", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bytesWritten\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 136, .structural_status = .integrated }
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
