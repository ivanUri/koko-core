// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcrypto.idl:252
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HkdfParams",
    .name = "HkdfParams",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcrypto.idl",
    .source_line = 252,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "Algorithm",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/HkdfParams/dictionary-member/hash/554f7b14bf6d39dc04347eca", .name = "hash", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"hash\",\"static\":false,\"special\":[],\"type\":\"HashAlgorithmIdentifier\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/HashAlgorithmIdentifier", .kind = .typedef, .native_kind = .typedef, .idl = "HashAlgorithmIdentifier", .name = "HashAlgorithmIdentifier", .nullable = false, .target = &.{ .id = "webref/typedef/AlgorithmIdentifier", .kind = .typedef, .native_kind = .typedef, .idl = "AlgorithmIdentifier", .name = "AlgorithmIdentifier", .nullable = false, .target = &.{ .id = "union/65d0e70a393a38456557a96d", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 253, .structural_status = .integrated }, structural.Member{ .id = "dictionary/HkdfParams/dictionary-member/info/9311aa9696e0eaafeadba41f", .name = "info", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"info\",\"static\":false,\"special\":[],\"type\":\"BufferSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/BufferSource", .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = &.{ .id = "union/2fe6f6658704a537ea27557c", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 255, .structural_status = .integrated }, structural.Member{ .id = "dictionary/HkdfParams/dictionary-member/salt/fabdf70a860a829976d2c753", .name = "salt", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"salt\",\"static\":false,\"special\":[],\"type\":\"BufferSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/BufferSource", .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = &.{ .id = "union/2fe6f6658704a537ea27557c", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 254, .structural_status = .integrated } },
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
