// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cross-origin-storage.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CrossOriginStorageManager",
    .name = "CrossOriginStorageManager",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "cross-origin-storage.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "CrossOriginStorageManager/operation/getFileHandle/216b13306c7b50041c86e164", .name = "getFileHandle", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getFileHandle\",\"static\":false,\"special\":[],\"type\":\"Promise<FileSystemFileHandle>\",\"returnType\":\"Promise<FileSystemFileHandle>\",\"arguments\":[{\"type\":\"CrossOriginStorageGetFileHandleHash\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CrossOriginStorageGetFileHandleOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "FileSystemFileHandle", .name = "FileSystemFileHandle", .nullable = false } } }, .return_type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "FileSystemFileHandle", .name = "FileSystemFileHandle", .nullable = false } } }, .arguments = &.{ .{ .name = "hash", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "CrossOriginStorageGetFileHandleHash", .name = "CrossOriginStorageGetFileHandleHash", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "CrossOriginStorageGetFileHandleOptions", .name = "CrossOriginStorageGetFileHandleOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "cross-origin-storage.idl", .source_line = 8, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
