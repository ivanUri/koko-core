// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: entries-api.idl:54
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/FileSystemDirectoryReader",
    .name = "FileSystemDirectoryReader",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "entries-api.idl",
    .source_line = 54,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "FileSystemDirectoryReader/operation/readEntries/048fe7cca068b7e189a09d14", .name = "readEntries", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"readEntries\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"FileSystemEntriesCallback\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"ErrorCallback\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "successCallback", .type = .{ .kind = .callback, .native_kind = .callback, .idl = "FileSystemEntriesCallback", .name = "FileSystemEntriesCallback", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "errorCallback", .type = .{ .kind = .callback, .native_kind = .callback, .idl = "ErrorCallback", .name = "ErrorCallback", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "entries-api.idl", .source_line = 55, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
