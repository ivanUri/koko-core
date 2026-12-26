// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: autofill-event.idl:15
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AutofillEventInit",
    .name = "AutofillEventInit",
    .kind = .dictionary,
    .specification = "EVENTS",
    .source_file = "autofill-event.idl",
    .source_line = 15,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AutofillEventInit/dictionary-member/allowRefill/5c22ef28b4df7fb2c2a0affa", .name = "allowRefill", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"allowRefill\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "true", .source_file = "autofill-event.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AutofillEventInit/dictionary-member/autofillValues/2b0b291980753c926ebe92cd", .name = "autofillValues", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"autofillValues\",\"static\":false,\"special\":[],\"type\":\"sequence<AutofillValueEntry>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/AutofillValueEntry", .kind = .dictionary, .native_kind = .dictionary, .idl = "AutofillValueEntry", .name = "AutofillValueEntry", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "autofill-event.idl", .source_line = 16, .structural_status = .integrated }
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
