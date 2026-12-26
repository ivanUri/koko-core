// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: file-system-access.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/FileSystemPermissionDescriptor",
    .name = "FileSystemPermissionDescriptor",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "file-system-access.idl",
    .source_line = 11,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "PermissionDescriptor",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/FileSystemPermissionDescriptor/dictionary-member/handle/9bb2ee778a68a122324bbced", .name = "handle", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"handle\",\"static\":false,\"special\":[],\"type\":\"FileSystemHandle\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/FileSystemHandle", .kind = .interface, .native_kind = .reference, .idl = "FileSystemHandle", .name = "FileSystemHandle", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "file-system-access.idl", .source_line = 12, .structural_status = .integrated }, structural.Member{ .id = "dictionary/FileSystemPermissionDescriptor/dictionary-member/mode/be59e47846a4e4bc74a24cb9", .name = "mode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mode\",\"static\":false,\"special\":[],\"type\":\"FileSystemPermissionMode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/FileSystemPermissionMode", .kind = .@"enum", .native_kind = .@"enum", .idl = "FileSystemPermissionMode", .name = "FileSystemPermissionMode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"read\"", .source_file = "file-system-access.idl", .source_line = 13, .structural_status = .integrated } },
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
