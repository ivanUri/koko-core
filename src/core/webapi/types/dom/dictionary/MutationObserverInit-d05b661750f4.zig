// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:185
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MutationObserverInit",
    .name = "MutationObserverInit",
    .kind = .dictionary,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 185,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MutationObserverInit/dictionary-member/attributeFilter/a0c6a0b7dc60f4724b2a93aa", .name = "attributeFilter", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"attributeFilter\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 192, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MutationObserverInit/dictionary-member/attributeOldValue/b9b5e899c3307afe1f41f3ac", .name = "attributeOldValue", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"attributeOldValue\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 190, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MutationObserverInit/dictionary-member/attributes/b8c51bc8c6400967a224499b", .name = "attributes", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"attributes\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 187, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MutationObserverInit/dictionary-member/characterData/0df4411137ff47c9e13aaab6", .name = "characterData", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"characterData\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 188, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MutationObserverInit/dictionary-member/characterDataOldValue/4bf0e4b52febc487ace28245", .name = "characterDataOldValue", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"characterDataOldValue\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 191, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MutationObserverInit/dictionary-member/childList/339ca1d21eb4472ced2ba7ec", .name = "childList", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"childList\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "dom.idl", .source_line = 186, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MutationObserverInit/dictionary-member/subtree/65c96fc6c07b724283caa31b", .name = "subtree", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"subtree\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "dom.idl", .source_line = 189, .structural_status = .integrated }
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
