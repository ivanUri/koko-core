// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: storage.idl:15
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/StorageManager",
    .name = "StorageManager",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "storage.idl",
    .source_line = 15,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "StorageManager/operation/estimate/4a928abd930b32f5fe1a3e45", .name = "estimate", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"estimate\",\"static\":false,\"special\":[],\"type\":\"Promise<StorageEstimate>\",\"returnType\":\"Promise<StorageEstimate>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/StorageEstimate", .kind = .dictionary, .native_kind = .dictionary, .idl = "StorageEstimate", .name = "StorageEstimate", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/StorageEstimate", .kind = .dictionary, .native_kind = .dictionary, .idl = "StorageEstimate", .name = "StorageEstimate", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "storage.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "StorageManager/operation/getDirectory/54d31e83938b51401aa85800", .name = "getDirectory", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getDirectory\",\"static\":false,\"special\":[],\"type\":\"Promise<FileSystemDirectoryHandle>\",\"returnType\":\"Promise<FileSystemDirectoryHandle>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/FileSystemDirectoryHandle", .kind = .interface, .native_kind = .reference, .idl = "FileSystemDirectoryHandle", .name = "FileSystemDirectoryHandle", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/FileSystemDirectoryHandle", .kind = .interface, .native_kind = .reference, .idl = "FileSystemDirectoryHandle", .name = "FileSystemDirectoryHandle", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "fs.idl", .source_line = 96, .structural_status = .integrated },
        structural.Member{ .id = "StorageManager/operation/persist/0843d6a8ee36f03f82e93295", .name = "persist", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"persist\",\"static\":false,\"special\":[],\"type\":\"Promise<boolean>\",\"returnType\":\"Promise<boolean>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "storage.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "StorageManager/operation/persisted/5158c245163d81fc0bd2328c", .name = "persisted", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"persisted\",\"static\":false,\"special\":[],\"type\":\"Promise<boolean>\",\"returnType\":\"Promise<boolean>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "storage.idl", .source_line = 16, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/storage/StorageManager.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
