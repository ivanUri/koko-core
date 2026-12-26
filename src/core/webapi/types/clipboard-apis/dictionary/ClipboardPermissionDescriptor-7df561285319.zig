// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: clipboard-apis.idl:67
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ClipboardPermissionDescriptor",
    .name = "ClipboardPermissionDescriptor",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "clipboard-apis.idl",
    .source_line = 67,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "PermissionDescriptor",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/ClipboardPermissionDescriptor/dictionary-member/allowWithoutGesture/740753195bf0bcaa22622f5f", .name = "allowWithoutGesture", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"allowWithoutGesture\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "clipboard-apis.idl", .source_line = 68, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
