// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webauthn.idl:366
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AuthenticationExtensionsPRFInputs",
    .name = "AuthenticationExtensionsPRFInputs",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webauthn.idl",
    .source_line = 366,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AuthenticationExtensionsPRFInputs/dictionary-member/eval/3d00cde5c6c15604c1d30e37", .name = "eval", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"eval\",\"static\":false,\"special\":[],\"type\":\"AuthenticationExtensionsPRFValues\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/AuthenticationExtensionsPRFValues", .kind = .dictionary, .native_kind = .dictionary, .idl = "AuthenticationExtensionsPRFValues", .name = "AuthenticationExtensionsPRFValues", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 367, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AuthenticationExtensionsPRFInputs/dictionary-member/evalByCredential/c3ddad382b62e667263f693b", .name = "evalByCredential", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"evalByCredential\",\"static\":false,\"special\":[],\"type\":\"record<DOMString,AuthenticationExtensionsPRFValues>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/record", .kind = .generic, .native_kind = .record, .idl = "record", .name = "record", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .{ .id = "webref/dictionary/AuthenticationExtensionsPRFValues", .kind = .dictionary, .native_kind = .dictionary, .idl = "AuthenticationExtensionsPRFValues", .name = "AuthenticationExtensionsPRFValues", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webauthn.idl", .source_line = 368, .structural_status = .integrated }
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
