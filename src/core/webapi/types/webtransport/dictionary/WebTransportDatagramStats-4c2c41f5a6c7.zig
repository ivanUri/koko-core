// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webtransport.idl:120
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/WebTransportDatagramStats",
    .name = "WebTransportDatagramStats",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webtransport.idl",
    .source_line = 120,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/WebTransportDatagramStats/dictionary-member/droppedIncoming/3df5eb92976679998000b801", .name = "droppedIncoming", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"droppedIncoming\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 121, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/WebTransportDatagramStats/dictionary-member/expiredIncoming/9ef7cca3c00668dbf3cac7fa", .name = "expiredIncoming", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"expiredIncoming\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 122, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/WebTransportDatagramStats/dictionary-member/expiredOutgoing/fa7fc08695bb67d58014391c", .name = "expiredOutgoing", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"expiredOutgoing\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 123, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/WebTransportDatagramStats/dictionary-member/lostOutgoing/4e8dc64c72943a658bef523a", .name = "lostOutgoing", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"lostOutgoing\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 124, .structural_status = .integrated }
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
