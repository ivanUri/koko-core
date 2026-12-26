// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webauthn.idl:382
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AuthenticationExtensionsPRFOutputs",
    .name = "AuthenticationExtensionsPRFOutputs",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webauthn.idl",
    .source_line = 382,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AuthenticationExtensionsPRFOutputs/dictionary-member/enabled/7c1dd5ab96ef302ef2b3c61a", .name = "enabled", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"enabled\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 383, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticationExtensionsPRFOutputs/dictionary-member/results/37810821b8925d0057dc5ba4", .name = "results", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"results\",\"static\":false,\"special\":[],\"type\":\"AuthenticationExtensionsPRFValues\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/AuthenticationExtensionsPRFValues", .kind = .dictionary, .native_kind = .dictionary, .idl = "AuthenticationExtensionsPRFValues", .name = "AuthenticationExtensionsPRFValues", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 384, .structural_status = .integrated }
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
