// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: entries-api.idl:34
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/FileSystemDirectoryEntry",
    .name = "FileSystemDirectoryEntry",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "entries-api.idl",
    .source_line = 34,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "FileSystemEntry",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "FileSystemDirectoryEntry/operation/createReader/d99b09374c5e906f2eb4493f", .name = "createReader", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"createReader\",\"static\":false,\"special\":[],\"type\":\"FileSystemDirectoryReader\",\"returnType\":\"FileSystemDirectoryReader\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/FileSystemDirectoryReader", .kind = .interface, .native_kind = .reference, .idl = "FileSystemDirectoryReader", .name = "FileSystemDirectoryReader", .nullable = false }, .return_type = .{ .id = "webref/interface/FileSystemDirectoryReader", .kind = .interface, .native_kind = .reference, .idl = "FileSystemDirectoryReader", .name = "FileSystemDirectoryReader", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "entries-api.idl", .source_line = 35, .structural_status = .integrated }, structural.Member{ .id = "FileSystemDirectoryEntry/operation/getDirectory/1a40a32e9f8a8381c4c86f62", .name = "getDirectory", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getDirectory\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"USVString?\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"FileSystemFlags\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]},{\"type\":\"FileSystemEntryCallback\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"ErrorCallback\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "path", .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = true }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/FileSystemFlags", .kind = .dictionary, .native_kind = .dictionary, .idl = "FileSystemFlags", .name = "FileSystemFlags", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" }, .{ .name = "successCallback", .type = .{ .id = "webref/callback/FileSystemEntryCallback", .kind = .callback, .native_kind = .callback, .idl = "FileSystemEntryCallback", .name = "FileSystemEntryCallback", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "errorCallback", .type = .{ .id = "webref/callback/ErrorCallback", .kind = .callback, .native_kind = .callback, .idl = "ErrorCallback", .name = "ErrorCallback", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "entries-api.idl", .source_line = 40, .structural_status = .integrated }, structural.Member{ .id = "FileSystemDirectoryEntry/operation/getFile/ae4d181faf2a8b6a74d8ed3d", .name = "getFile", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getFile\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"USVString?\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"FileSystemFlags\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]},{\"type\":\"FileSystemEntryCallback\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"ErrorCallback\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "path", .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = true }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/FileSystemFlags", .kind = .dictionary, .native_kind = .dictionary, .idl = "FileSystemFlags", .name = "FileSystemFlags", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" }, .{ .name = "successCallback", .type = .{ .id = "webref/callback/FileSystemEntryCallback", .kind = .callback, .native_kind = .callback, .idl = "FileSystemEntryCallback", .name = "FileSystemEntryCallback", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "errorCallback", .type = .{ .id = "webref/callback/ErrorCallback", .kind = .callback, .native_kind = .callback, .idl = "ErrorCallback", .name = "ErrorCallback", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "entries-api.idl", .source_line = 36, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
