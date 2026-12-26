// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcrypto.idl:242
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HmacKeyAlgorithm",
    .name = "HmacKeyAlgorithm",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcrypto.idl",
    .source_line = 242,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "KeyAlgorithm",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/HmacKeyAlgorithm/dictionary-member/hash/554f7b14bf6d39dc04347eca", .name = "hash", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"hash\",\"static\":false,\"special\":[],\"type\":\"KeyAlgorithm\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/KeyAlgorithm", .kind = .dictionary, .native_kind = .dictionary, .idl = "KeyAlgorithm", .name = "KeyAlgorithm", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 243, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HmacKeyAlgorithm/dictionary-member/length/4a776683b7c5d03734db0c1d", .name = "length", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 244, .structural_status = .integrated }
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
