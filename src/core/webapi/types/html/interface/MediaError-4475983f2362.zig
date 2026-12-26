// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:633
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/MediaError",
    .name = "MediaError",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 633,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "MediaError/attribute/code/df43a45b85367a1117c5b44b", .name = "code", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"code\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 639, .structural_status = .integrated },
        structural.Member{ .id = "MediaError/attribute/message/290bfd568940aaee391a01cf", .name = "message", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"message\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 640, .structural_status = .integrated },
        structural.Member{ .id = "MediaError/constant/MEDIA_ERR_ABORTED/1c2aadb38cc1054ad76e9d92", .name = "MEDIA_ERR_ABORTED", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"MEDIA_ERR_ABORTED\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 634, .structural_status = .integrated },
        structural.Member{ .id = "MediaError/constant/MEDIA_ERR_DECODE/04ee320fa01aa00d279c490a", .name = "MEDIA_ERR_DECODE", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"MEDIA_ERR_DECODE\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 636, .structural_status = .integrated },
        structural.Member{ .id = "MediaError/constant/MEDIA_ERR_NETWORK/759ffdcb61a035c11e688549", .name = "MEDIA_ERR_NETWORK", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"MEDIA_ERR_NETWORK\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 635, .structural_status = .integrated },
        structural.Member{ .id = "MediaError/constant/MEDIA_ERR_SRC_NOT_SUPPORTED/603e3ef36c9b0bb79fe75279", .name = "MEDIA_ERR_SRC_NOT_SUPPORTED", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"MEDIA_ERR_SRC_NOT_SUPPORTED\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 637, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/media/MediaError.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
