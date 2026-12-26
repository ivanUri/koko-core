// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: performance-timeline.idl:14
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PerformanceEntry",
    .name = "PerformanceEntry",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "performance-timeline.idl",
    .source_line = 14,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PerformanceEntry/attribute/duration/9eab9771858f8c33dbfb7824", .name = "duration", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"duration\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "performance-timeline.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceEntry/attribute/entryType/c8486caa3444d81839ee7575", .name = "entryType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"entryType\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "performance-timeline.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceEntry/attribute/id/5e373901d658b7b57bee071e", .name = "id", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "performance-timeline.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceEntry/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "performance-timeline.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceEntry/attribute/navigationId/ba29fd05125521a5cb7477c1", .name = "navigationId", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"navigationId\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "performance-timeline.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceEntry/attribute/startTime/b96aa813249125b1c0e4bf77", .name = "startTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"startTime\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "performance-timeline.idl", .source_line = 18, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceEntry/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":\"object\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "performance-timeline.idl", .source_line = 21, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/performance-timeline/Performance.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
