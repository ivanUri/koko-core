// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fs.idl:71
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/FileSystemWritableFileStream",
    .name = "FileSystemWritableFileStream",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "fs.idl",
    .source_line = 71,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "WritableStream",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "FileSystemWritableFileStream/operation/seek/40b6a8c1fa866b049a5d87af", .name = "seek", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"seek\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"unsigned long long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{ .{ .name = "position", .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "fs.idl", .source_line = 73, .structural_status = .integrated },
        structural.Member{ .id = "FileSystemWritableFileStream/operation/truncate/8fff41c2918c7ba04ee7be3d", .name = "truncate", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"truncate\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"unsigned long long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{ .{ .name = "size", .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "fs.idl", .source_line = 74, .structural_status = .integrated },
        structural.Member{ .id = "FileSystemWritableFileStream/operation/write/9ed36f7ec51f5171661ea0c0", .name = "write", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"write\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"FileSystemWriteChunkType\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{ .{ .name = "data", .type = .{ .id = "webref/typedef/FileSystemWriteChunkType", .kind = .typedef, .native_kind = .typedef, .idl = "FileSystemWriteChunkType", .name = "FileSystemWriteChunkType", .nullable = false, .target = &.{ .id = "union/19a199c44aed6126bac399b0", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "fs.idl", .source_line = 72, .structural_status = .integrated }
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
