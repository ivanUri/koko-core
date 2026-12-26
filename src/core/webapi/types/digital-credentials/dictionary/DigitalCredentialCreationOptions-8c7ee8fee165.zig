// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: digital-credentials.idl:23
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/DigitalCredentialCreationOptions",
    .name = "DigitalCredentialCreationOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "digital-credentials.idl",
    .source_line = 23,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/DigitalCredentialCreationOptions/dictionary-member/requests/6b8a31555e9a82a4325630fe", .name = "requests", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"requests\",\"static\":false,\"special\":[],\"type\":\"sequence<DigitalCredentialCreateRequest>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "DigitalCredentialCreateRequest", .name = "DigitalCredentialCreateRequest", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "digital-credentials.idl", .source_line = 24, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
