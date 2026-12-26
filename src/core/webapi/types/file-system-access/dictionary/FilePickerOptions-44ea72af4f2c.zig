// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: file-system-access.idl:42
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/FilePickerOptions",
    .name = "FilePickerOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "file-system-access.idl",
    .source_line = 42,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/FilePickerOptions/dictionary-member/excludeAcceptAllOption/87ed88666c017d8455da9a89", .name = "excludeAcceptAllOption", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"excludeAcceptAllOption\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "file-system-access.idl", .source_line = 44, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FilePickerOptions/dictionary-member/id/ea5f400ac4b65e2542b71ef6", .name = "id", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "file-system-access.idl", .source_line = 45, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FilePickerOptions/dictionary-member/startIn/86e939fd05b34018d1991b30", .name = "startIn", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"startIn\",\"static\":false,\"special\":[],\"type\":\"StartInDirectory\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/StartInDirectory", .kind = .typedef, .native_kind = .typedef, .idl = "StartInDirectory", .name = "StartInDirectory", .nullable = false, .target = &.{ .id = "union/5948508a756a9625709c3c0d", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "file-system-access.idl", .source_line = 46, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FilePickerOptions/dictionary-member/types/1ae2cfc714ca0f7302e6f845", .name = "types", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"types\",\"static\":false,\"special\":[],\"type\":\"sequence<FilePickerAcceptType>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/FilePickerAcceptType", .kind = .dictionary, .native_kind = .dictionary, .idl = "FilePickerAcceptType", .name = "FilePickerAcceptType", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "file-system-access.idl", .source_line = 43, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
