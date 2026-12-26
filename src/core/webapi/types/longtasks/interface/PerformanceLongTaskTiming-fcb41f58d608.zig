// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: longtasks.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PerformanceLongTaskTiming",
    .name = "PerformanceLongTaskTiming",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "longtasks.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "PerformanceEntry",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PerformanceLongTaskTiming/attribute/attribution/0bc88c1d609230d2dc07836f", .name = "attribution", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"attribution\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<TaskAttributionTiming>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/TaskAttributionTiming", .kind = .interface, .native_kind = .reference, .idl = "TaskAttributionTiming", .name = "TaskAttributionTiming", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "longtasks.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceLongTaskTiming/attribute/duration/9eab9771858f8c33dbfb7824", .name = "duration", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"duration\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "longtasks.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceLongTaskTiming/attribute/entryType/c8486caa3444d81839ee7575", .name = "entryType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"entryType\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "longtasks.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceLongTaskTiming/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "longtasks.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceLongTaskTiming/attribute/startTime/b96aa813249125b1c0e4bf77", .name = "startTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"startTime\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "longtasks.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceLongTaskTiming/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":\"object\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "longtasks.idl", .source_line = 15, .structural_status = .integrated }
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
