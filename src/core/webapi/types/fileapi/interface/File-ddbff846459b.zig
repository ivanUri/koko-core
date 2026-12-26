// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: FileAPI.idl:37
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/File",
    .name = "File",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "FileAPI.idl",
    .source_line = 37,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "Blob",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "File/attribute/lastModified/3060272f3529acbd2346066c", .name = "lastModified", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"lastModified\",\"static\":false,\"special\":[],\"type\":\"long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/long long", .kind = .builtin, .native_kind = .i64, .idl = "long long", .name = "long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "FileAPI.idl", .source_line = 42, .structural_status = .integrated },
        structural.Member{ .id = "File/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "FileAPI.idl", .source_line = 41, .structural_status = .integrated },
        structural.Member{ .id = "File/attribute/webkitRelativePath/e165536fb685c57a00fd4543", .name = "webkitRelativePath", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"webkitRelativePath\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "entries-api.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "File/constructor/constructor/5cdf105d22a34e33eec1cf8e", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"sequence<BlobPart>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"FilePropertyBag\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "fileBits", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/typedef/BlobPart", .kind = .typedef, .native_kind = .typedef, .idl = "BlobPart", .name = "BlobPart", .nullable = false, .target = &.{ .id = "union/3eeaa3031c749fc50f5f8c07", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "fileName", .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/FilePropertyBag", .kind = .dictionary, .native_kind = .dictionary, .idl = "FilePropertyBag", .name = "FilePropertyBag", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "FileAPI.idl", .source_line = 38, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/fileapi/File.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
