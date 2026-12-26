// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:409
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ShadowRootInit",
    .name = "ShadowRootInit",
    .kind = .dictionary,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 409,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ShadowRootInit/dictionary-member/clonable/d9fe282cf7418d1e34371e9d", .name = "clonable", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"clonable\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "dom.idl", .source_line = 414, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ShadowRootInit/dictionary-member/customElementRegistry/6d72741d8cb2b544c69a80c6", .name = "customElementRegistry", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"customElementRegistry\",\"static\":false,\"special\":[],\"type\":\"CustomElementRegistry?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CustomElementRegistry", .kind = .interface, .native_kind = .reference, .idl = "CustomElementRegistry", .name = "CustomElementRegistry", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 415, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ShadowRootInit/dictionary-member/delegatesFocus/17d12c4dfd74e2024f30f52f", .name = "delegatesFocus", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"delegatesFocus\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "dom.idl", .source_line = 411, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ShadowRootInit/dictionary-member/mode/be59e47846a4e4bc74a24cb9", .name = "mode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mode\",\"static\":false,\"special\":[],\"type\":\"ShadowRootMode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/ShadowRootMode", .kind = .enum, .native_kind = .enum, .idl = "ShadowRootMode", .name = "ShadowRootMode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 410, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ShadowRootInit/dictionary-member/serializable/236a8b152b120adab274be8a", .name = "serializable", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"serializable\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "dom.idl", .source_line = 412, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ShadowRootInit/dictionary-member/slotAssignment/ef698f9fdca53efa0fc1ef2b", .name = "slotAssignment", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"slotAssignment\",\"static\":false,\"special\":[],\"type\":\"SlotAssignmentMode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/SlotAssignmentMode", .kind = .enum, .native_kind = .enum, .idl = "SlotAssignmentMode", .name = "SlotAssignmentMode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"named\"", .source_file = "dom.idl", .source_line = 413, .structural_status = .integrated }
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
