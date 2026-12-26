// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: storage-buckets.idl:21
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/StorageBucketOptions",
    .name = "StorageBucketOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "storage-buckets.idl",
    .source_line = 21,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/StorageBucketOptions/dictionary-member/expires/ab37d8b90a8245952c803b45", .name = "expires", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"expires\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "storage-buckets.idl", .source_line = 24, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/StorageBucketOptions/dictionary-member/persisted/351182743eeda5e85379778e", .name = "persisted", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"persisted\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "storage-buckets.idl", .source_line = 22, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/StorageBucketOptions/dictionary-member/quota/661b26925b1d60b706cf0528", .name = "quota", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"quota\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "storage-buckets.idl", .source_line = 23, .structural_status = .integrated }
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
