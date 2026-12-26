// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: event-timing.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PerformanceEventTiming",
    .name = "PerformanceEventTiming",
    .kind = .interface,
    .specification = "EVENTS",
    .source_file = "event-timing.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "PerformanceEntry",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PerformanceEventTiming/attribute/cancelable/8347785b2bf4ed15a04ca19f", .name = "cancelable", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"cancelable\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "event-timing.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceEventTiming/attribute/interactionId/aff4d28b6b1bd614742155fb", .name = "interactionId", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"interactionId\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "event-timing.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceEventTiming/attribute/processingEnd/69684556c1c39a625af09782", .name = "processingEnd", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"processingEnd\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "event-timing.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceEventTiming/attribute/processingStart/29257355e26fe3a6eb51969c", .name = "processingStart", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"processingStart\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "event-timing.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceEventTiming/attribute/target/3aac9f37fcfd37eccb352d71", .name = "target", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"target\",\"static\":false,\"special\":[],\"type\":\"Node?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "event-timing.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceEventTiming/attribute/targetSelector/c7e5ead940dff45a12489699", .name = "targetSelector", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"targetSelector\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "event-timing.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceEventTiming/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":\"object\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "event-timing.idl", .source_line = 14, .structural_status = .integrated }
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
