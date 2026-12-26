// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: deprecation-reporting.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/DeprecationReportBody",
    .name = "DeprecationReportBody",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "deprecation-reporting.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "ReportBody",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "DeprecationReportBody/attribute/anticipatedRemoval/d4cd8fba335fc2d720f43c25", .name = "anticipatedRemoval", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"anticipatedRemoval\",\"static\":false,\"special\":[],\"type\":\"object?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "deprecation-reporting.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "DeprecationReportBody/attribute/columnNumber/8c15da2b839016ef3dfb0a94", .name = "columnNumber", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"columnNumber\",\"static\":false,\"special\":[],\"type\":\"unsigned long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "deprecation-reporting.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "DeprecationReportBody/attribute/id/5e373901d658b7b57bee071e", .name = "id", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "deprecation-reporting.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "DeprecationReportBody/attribute/lineNumber/2d50857af35d79013f7cc3e4", .name = "lineNumber", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"lineNumber\",\"static\":false,\"special\":[],\"type\":\"unsigned long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "deprecation-reporting.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "DeprecationReportBody/attribute/message/290bfd568940aaee391a01cf", .name = "message", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"message\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "deprecation-reporting.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "DeprecationReportBody/attribute/sourceFile/b9609e13699f8324c31ae5d4", .name = "sourceFile", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sourceFile\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "deprecation-reporting.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "DeprecationReportBody/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":\"object\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "deprecation-reporting.idl", .source_line = 8, .structural_status = .integrated }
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
