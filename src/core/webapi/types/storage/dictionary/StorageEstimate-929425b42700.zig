// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: storage.idl:22
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/StorageEstimate",
    .name = "StorageEstimate",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "storage.idl",
    .source_line = 22,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/StorageEstimate/dictionary-member/quota/661b26925b1d60b706cf0528", .name = "quota", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"quota\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "storage.idl", .source_line = 24, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/StorageEstimate/dictionary-member/usage/7d441eb4e981ff1b915c2dcc", .name = "usage", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"usage\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "storage.idl", .source_line = 23, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/storage/StorageManager.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
