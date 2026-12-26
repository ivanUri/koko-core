// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: js-self-profiling.idl:26
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ProfilerSample",
    .name = "ProfilerSample",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "js-self-profiling.idl",
    .source_line = 26,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ProfilerSample/dictionary-member/marker/8a6d9d2cc9becf4de8003423", .name = "marker", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"marker\",\"static\":false,\"special\":[],\"type\":\"ProfilerMarker?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ProfilerMarker", .kind = .enum, .native_kind = .enum, .idl = "ProfilerMarker", .name = "ProfilerMarker", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "js-self-profiling.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ProfilerSample/dictionary-member/stackId/307ba7ec25648056e0cd7e27", .name = "stackId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"stackId\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "js-self-profiling.idl", .source_line = 28, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ProfilerSample/dictionary-member/timestamp/76a6b941595186b1f0250dff", .name = "timestamp", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"timestamp\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "js-self-profiling.idl", .source_line = 27, .structural_status = .integrated }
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
