// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webauthn.idl:386
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AuthenticationExtensionsPRFOutputsJSON",
    .name = "AuthenticationExtensionsPRFOutputsJSON",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webauthn.idl",
    .source_line = 386,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AuthenticationExtensionsPRFOutputsJSON/dictionary-member/enabled/7c1dd5ab96ef302ef2b3c61a", .name = "enabled", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"enabled\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 387, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticationExtensionsPRFOutputsJSON/dictionary-member/results/37810821b8925d0057dc5ba4", .name = "results", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"results\",\"static\":false,\"special\":[],\"type\":\"AuthenticationExtensionsPRFValuesJSON\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/AuthenticationExtensionsPRFValuesJSON", .kind = .dictionary, .native_kind = .dictionary, .idl = "AuthenticationExtensionsPRFValuesJSON", .name = "AuthenticationExtensionsPRFValuesJSON", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 388, .structural_status = .integrated }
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
