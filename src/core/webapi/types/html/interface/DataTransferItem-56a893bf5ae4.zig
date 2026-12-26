// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1810
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/DataTransferItem",
    .name = "DataTransferItem",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1810,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "DataTransferItem/attribute/kind/4c3c12b67519c07c1b71c77e", .name = "kind", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"kind\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1811, .structural_status = .integrated },
        .{ .id = "DataTransferItem/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1812, .structural_status = .integrated },
        .{ .id = "DataTransferItem/operation/getAsFile/7cb82ace80dce8fe4388be79", .name = "getAsFile", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getAsFile\",\"static\":false,\"special\":[],\"type\":\"File?\",\"returnType\":\"File?\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "File", .name = "File", .nullable = true }, .return_type = .{ .kind = .interface, .native_kind = .reference, .idl = "File", .name = "File", .nullable = true }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1814, .structural_status = .integrated },
        .{ .id = "DataTransferItem/operation/getAsFileSystemHandle/572849f67707c32f774b10dc", .name = "getAsFileSystemHandle", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getAsFileSystemHandle\",\"static\":false,\"special\":[],\"type\":\"Promise<FileSystemHandle?>\",\"returnType\":\"Promise<FileSystemHandle?>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "FileSystemHandle", .name = "FileSystemHandle", .nullable = true } } }, .return_type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "FileSystemHandle", .name = "FileSystemHandle", .nullable = true } } }, .arguments = &.{}, .default_value = "", .source_file = "file-system-access.idl", .source_line = 71, .structural_status = .integrated },
        .{ .id = "DataTransferItem/operation/getAsString/dc9dfff070769fac5bfcb691", .name = "getAsString", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getAsString\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"FunctionStringCallback?\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "_callback", .type = .{ .kind = .callback, .native_kind = .callback, .idl = "FunctionStringCallback", .name = "FunctionStringCallback", .nullable = true }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 1813, .structural_status = .integrated },
        .{ .id = "DataTransferItem/operation/webkitGetAsEntry/d51026d955ce21f9a86d7d88", .name = "webkitGetAsEntry", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"webkitGetAsEntry\",\"static\":false,\"special\":[],\"type\":\"FileSystemEntry?\",\"returnType\":\"FileSystemEntry?\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "FileSystemEntry", .name = "FileSystemEntry", .nullable = true }, .return_type = .{ .kind = .interface, .native_kind = .reference, .idl = "FileSystemEntry", .name = "FileSystemEntry", .nullable = true }, .arguments = &.{}, .default_value = "", .source_file = "entries-api.idl", .source_line = 16, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/event/DataTransferItem.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};
