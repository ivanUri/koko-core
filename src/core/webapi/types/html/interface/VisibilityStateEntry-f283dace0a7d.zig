// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1709
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/VisibilityStateEntry",
    .name = "VisibilityStateEntry",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1709,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "PerformanceEntry",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "VisibilityStateEntry/attribute/duration/9eab9771858f8c33dbfb7824", .name = "duration", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"duration\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1713, .structural_status = .integrated },
        structural.Member{ .id = "VisibilityStateEntry/attribute/entryType/c8486caa3444d81839ee7575", .name = "entryType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"entryType\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1711, .structural_status = .integrated },
        structural.Member{ .id = "VisibilityStateEntry/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1710, .structural_status = .integrated },
        structural.Member{ .id = "VisibilityStateEntry/attribute/startTime/b96aa813249125b1c0e4bf77", .name = "startTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"startTime\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1712, .structural_status = .integrated }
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
