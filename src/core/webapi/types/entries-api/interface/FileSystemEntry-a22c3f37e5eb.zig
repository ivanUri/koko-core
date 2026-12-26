// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: entries-api.idl:22
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/FileSystemEntry",
    .name = "FileSystemEntry",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "entries-api.idl",
    .source_line = 22,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "FileSystemEntry/attribute/filesystem/5cfa69384bc8bc22602f256a", .name = "filesystem", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"filesystem\",\"static\":false,\"special\":[],\"type\":\"FileSystem\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/FileSystem", .kind = .interface, .native_kind = .reference, .idl = "FileSystem", .name = "FileSystem", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "entries-api.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "FileSystemEntry/attribute/fullPath/f9a7e5a24446da92b7ea1561", .name = "fullPath", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"fullPath\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "entries-api.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "FileSystemEntry/attribute/isDirectory/c635ca027a6b18c7fa8bc680", .name = "isDirectory", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"isDirectory\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "entries-api.idl", .source_line = 24, .structural_status = .integrated },
        structural.Member{ .id = "FileSystemEntry/attribute/isFile/b5e2d940a4cc326fa27aa4d9", .name = "isFile", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"isFile\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "entries-api.idl", .source_line = 23, .structural_status = .integrated },
        structural.Member{ .id = "FileSystemEntry/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "entries-api.idl", .source_line = 25, .structural_status = .integrated },
        structural.Member{ .id = "FileSystemEntry/operation/getParent/5f1f621d344ab4647715fab6", .name = "getParent", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getParent\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"FileSystemEntryCallback\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"ErrorCallback\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "successCallback", .type = .{ .id = "webref/callback/FileSystemEntryCallback", .kind = .callback, .native_kind = .callback, .idl = "FileSystemEntryCallback", .name = "FileSystemEntryCallback", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "errorCallback", .type = .{ .id = "webref/callback/ErrorCallback", .kind = .callback, .native_kind = .callback, .idl = "ErrorCallback", .name = "ErrorCallback", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "entries-api.idl", .source_line = 29, .structural_status = .integrated }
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
