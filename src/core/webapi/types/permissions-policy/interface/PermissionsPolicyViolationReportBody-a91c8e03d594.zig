// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: permissions-policy.idl:23
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PermissionsPolicyViolationReportBody",
    .name = "PermissionsPolicyViolationReportBody",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "permissions-policy.idl",
    .source_line = 23,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "ReportBody",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PermissionsPolicyViolationReportBody/attribute/allowAttribute/ff7a83dfdbec838a39d74b9e", .name = "allowAttribute", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"allowAttribute\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "permissions-policy.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "PermissionsPolicyViolationReportBody/attribute/columnNumber/8c15da2b839016ef3dfb0a94", .name = "columnNumber", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"columnNumber\",\"static\":false,\"special\":[],\"type\":\"long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "permissions-policy.idl", .source_line = 28, .structural_status = .integrated },
        structural.Member{ .id = "PermissionsPolicyViolationReportBody/attribute/disposition/48dbe19492e3e7b9d7af0626", .name = "disposition", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"disposition\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "permissions-policy.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "PermissionsPolicyViolationReportBody/attribute/featureId/4edaf4037222c2c0544fa42e", .name = "featureId", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"featureId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "permissions-policy.idl", .source_line = 25, .structural_status = .integrated },
        structural.Member{ .id = "PermissionsPolicyViolationReportBody/attribute/lineNumber/2d50857af35d79013f7cc3e4", .name = "lineNumber", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"lineNumber\",\"static\":false,\"special\":[],\"type\":\"long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "permissions-policy.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "PermissionsPolicyViolationReportBody/attribute/sourceFile/b9609e13699f8324c31ae5d4", .name = "sourceFile", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sourceFile\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "permissions-policy.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "PermissionsPolicyViolationReportBody/attribute/srcAttribute/25000f6931d6bc3c51f1eb84", .name = "srcAttribute", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"srcAttribute\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "permissions-policy.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "PermissionsPolicyViolationReportBody/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":\"object\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "permissions-policy.idl", .source_line = 24, .structural_status = .integrated }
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
