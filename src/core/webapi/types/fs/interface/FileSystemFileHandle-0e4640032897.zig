// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fs.idl:24
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/FileSystemFileHandle",
    .name = "FileSystemFileHandle",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "fs.idl",
    .source_line = 24,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "FileSystemHandle",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "FileSystemFileHandle/operation/createSyncAccessHandle/408ae10e63ed60600c26d300", .name = "createSyncAccessHandle", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"createSyncAccessHandle\",\"static\":false,\"special\":[],\"type\":\"Promise<FileSystemSyncAccessHandle>\",\"returnType\":\"Promise<FileSystemSyncAccessHandle>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/FileSystemSyncAccessHandle", .kind = .interface, .native_kind = .reference, .idl = "FileSystemSyncAccessHandle", .name = "FileSystemSyncAccessHandle", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/FileSystemSyncAccessHandle", .kind = .interface, .native_kind = .reference, .idl = "FileSystemSyncAccessHandle", .name = "FileSystemSyncAccessHandle", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "fs.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "FileSystemFileHandle/operation/createWritable/28dfd4e5a7ea1a93befff623", .name = "createWritable", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"createWritable\",\"static\":false,\"special\":[],\"type\":\"Promise<FileSystemWritableFileStream>\",\"returnType\":\"Promise<FileSystemWritableFileStream>\",\"arguments\":[{\"type\":\"FileSystemCreateWritableOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/FileSystemWritableFileStream", .kind = .interface, .native_kind = .reference, .idl = "FileSystemWritableFileStream", .name = "FileSystemWritableFileStream", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/FileSystemWritableFileStream", .kind = .interface, .native_kind = .reference, .idl = "FileSystemWritableFileStream", .name = "FileSystemWritableFileStream", .nullable = false } } }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/FileSystemCreateWritableOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "FileSystemCreateWritableOptions", .name = "FileSystemCreateWritableOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "fs.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "FileSystemFileHandle/operation/getFile/f4ce37dbce76fc0771d96406", .name = "getFile", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getFile\",\"static\":false,\"special\":[],\"type\":\"Promise<File>\",\"returnType\":\"Promise<File>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/File", .kind = .interface, .native_kind = .reference, .idl = "File", .name = "File", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/File", .kind = .interface, .native_kind = .reference, .idl = "File", .name = "File", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "fs.idl", .source_line = 25, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
