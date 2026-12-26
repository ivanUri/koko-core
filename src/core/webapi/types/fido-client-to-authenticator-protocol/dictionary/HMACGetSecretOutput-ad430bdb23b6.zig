// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fido-client-to-authenticator-protocol.idl:52
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HMACGetSecretOutput",
    .name = "HMACGetSecretOutput",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "fido-client-to-authenticator-protocol.idl",
    .source_line = 52,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/HMACGetSecretOutput/dictionary-member/output1/164c1cd028365e7326abc072", .name = "output1", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"output1\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fido-client-to-authenticator-protocol.idl", .source_line = 53, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HMACGetSecretOutput/dictionary-member/output2/7275a537d7e2af5dad718892", .name = "output2", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"output2\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "fido-client-to-authenticator-protocol.idl", .source_line = 54, .structural_status = .integrated }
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
