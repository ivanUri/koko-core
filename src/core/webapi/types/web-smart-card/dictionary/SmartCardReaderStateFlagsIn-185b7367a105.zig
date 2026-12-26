// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-smart-card.idl:41
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SmartCardReaderStateFlagsIn",
    .name = "SmartCardReaderStateFlagsIn",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-smart-card.idl",
    .source_line = 41,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SmartCardReaderStateFlagsIn/dictionary-member/empty/da5212015187d78892c0be23", .name = "empty", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"empty\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "web-smart-card.idl", .source_line = 45, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SmartCardReaderStateFlagsIn/dictionary-member/exclusive/86c93c97d0a076bc456f5eb3", .name = "exclusive", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"exclusive\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "web-smart-card.idl", .source_line = 47, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SmartCardReaderStateFlagsIn/dictionary-member/ignore/bad955ecff1a40964f857272", .name = "ignore", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"ignore\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "web-smart-card.idl", .source_line = 43, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SmartCardReaderStateFlagsIn/dictionary-member/inuse/ff0ee3df9938fd0cc24629a3", .name = "inuse", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"inuse\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "web-smart-card.idl", .source_line = 48, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SmartCardReaderStateFlagsIn/dictionary-member/mute/93b653b67a8314ec01dd83cc", .name = "mute", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mute\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "web-smart-card.idl", .source_line = 49, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SmartCardReaderStateFlagsIn/dictionary-member/present/b254aa7fca7cfe18e86e8dcd", .name = "present", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"present\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "web-smart-card.idl", .source_line = 46, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SmartCardReaderStateFlagsIn/dictionary-member/unavailable/ed65f92e51c86d21a01e3c74", .name = "unavailable", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"unavailable\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "web-smart-card.idl", .source_line = 44, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SmartCardReaderStateFlagsIn/dictionary-member/unaware/c5262916ddb1f8292caed6e6", .name = "unaware", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"unaware\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "web-smart-card.idl", .source_line = 42, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SmartCardReaderStateFlagsIn/dictionary-member/unpowered/1a750c4f740d46c3aca9f7d5", .name = "unpowered", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"unpowered\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "web-smart-card.idl", .source_line = 50, .structural_status = .integrated }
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
