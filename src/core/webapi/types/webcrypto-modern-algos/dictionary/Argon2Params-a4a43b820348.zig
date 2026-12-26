// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcrypto-modern-algos.idl:110
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/Argon2Params",
    .name = "Argon2Params",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcrypto-modern-algos.idl",
    .source_line = 110,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "Algorithm",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/Argon2Params/dictionary-member/associatedData/b2734da22ec3ad2a65ce9c77", .name = "associatedData", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"associatedData\",\"static\":false,\"special\":[],\"type\":\"BufferSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/BufferSource", .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = &.{ .id = "union/2fe6f6658704a537ea27557c", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto-modern-algos.idl", .source_line = 117, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Argon2Params/dictionary-member/memory/90dcb21c78009498ac282ab2", .name = "memory", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"memory\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto-modern-algos.idl", .source_line = 113, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Argon2Params/dictionary-member/nonce/79b9b4bbb52c1cda16b545c4", .name = "nonce", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"nonce\",\"static\":false,\"special\":[],\"type\":\"BufferSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/BufferSource", .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = &.{ .id = "union/2fe6f6658704a537ea27557c", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto-modern-algos.idl", .source_line = 111, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Argon2Params/dictionary-member/parallelism/4111865ecd95c3f326dd5980", .name = "parallelism", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"parallelism\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto-modern-algos.idl", .source_line = 112, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Argon2Params/dictionary-member/passes/3cad3d6894ddb2fd31b6c80d", .name = "passes", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"passes\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto-modern-algos.idl", .source_line = 114, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Argon2Params/dictionary-member/secretValue/8fdec9151fddc366350ac989", .name = "secretValue", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"secretValue\",\"static\":false,\"special\":[],\"type\":\"BufferSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/BufferSource", .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = &.{ .id = "union/2fe6f6658704a537ea27557c", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto-modern-algos.idl", .source_line = 116, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Argon2Params/dictionary-member/version/920d6ceb543da5dbfd7ebda5", .name = "version", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"version\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto-modern-algos.idl", .source_line = 115, .structural_status = .integrated }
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
