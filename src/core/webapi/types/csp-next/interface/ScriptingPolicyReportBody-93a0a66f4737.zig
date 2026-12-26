// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: csp-next.idl:14
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ScriptingPolicyReportBody",
    .name = "ScriptingPolicyReportBody",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "csp-next.idl",
    .source_line = 14,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "ReportBody",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ScriptingPolicyReportBody/attribute/colno/2335ab55c71928661334f047", .name = "colno", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"colno\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "csp-next.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "ScriptingPolicyReportBody/attribute/lineno/9bdc17220563e4542f6f7ff3", .name = "lineno", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"lineno\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "csp-next.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "ScriptingPolicyReportBody/attribute/violationSample/c55018d3efeebf530af5671b", .name = "violationSample", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"violationSample\",\"static\":false,\"special\":[],\"type\":\"USVString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "csp-next.idl", .source_line = 18, .structural_status = .integrated },
        structural.Member{ .id = "ScriptingPolicyReportBody/attribute/violationType/9ba59f8b9be1cadedd8ffcdf", .name = "violationType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"violationType\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "csp-next.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "ScriptingPolicyReportBody/attribute/violationURL/0c01623c25366b895ff4c3c0", .name = "violationURL", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"violationURL\",\"static\":false,\"special\":[],\"type\":\"USVString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "csp-next.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "ScriptingPolicyReportBody/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":\"object\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "csp-next.idl", .source_line = 15, .structural_status = .integrated }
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
