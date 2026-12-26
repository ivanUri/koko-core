// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: entries-api.idl:61
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/FileSystemFileEntry",
    .name = "FileSystemFileEntry",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "entries-api.idl",
    .source_line = 61,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "FileSystemEntry",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "FileSystemFileEntry/operation/file/86e21cf01ecbb9672e38acae", .name = "file", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"file\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"FileCallback\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"ErrorCallback\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "successCallback", .type = .{ .id = "webref/callback/FileCallback", .kind = .callback, .native_kind = .callback, .idl = "FileCallback", .name = "FileCallback", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "errorCallback", .type = .{ .id = "webref/callback/ErrorCallback", .kind = .callback, .native_kind = .callback, .idl = "ErrorCallback", .name = "ErrorCallback", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "entries-api.idl", .source_line = 62, .structural_status = .integrated }},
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
