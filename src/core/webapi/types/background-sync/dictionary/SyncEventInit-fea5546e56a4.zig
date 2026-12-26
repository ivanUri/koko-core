// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: background-sync.idl:27
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SyncEventInit",
    .name = "SyncEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "background-sync.idl",
    .source_line = 27,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "ExtendableEventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SyncEventInit/dictionary-member/lastChance/a54bdddc30197eaf7b1a27e0", .name = "lastChance", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"lastChance\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "background-sync.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SyncEventInit/dictionary-member/tag/4db0738ae17f8ede10959467", .name = "tag", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"tag\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "background-sync.idl", .source_line = 28, .structural_status = .integrated }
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
