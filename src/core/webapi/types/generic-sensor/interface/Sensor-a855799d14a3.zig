// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: generic-sensor.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Sensor",
    .name = "Sensor",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "generic-sensor.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "Window" },
    .secure_context = true,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Sensor/attribute/activated/aa9b67682152e3c9adb8b79f", .name = "activated", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"activated\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "generic-sensor.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "Sensor/attribute/hasReading/a874d22b1348be195091c805", .name = "hasReading", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"hasReading\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "generic-sensor.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "Sensor/attribute/onactivate/188499382e4877a45012cb3b", .name = "onactivate", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onactivate\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "generic-sensor.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "Sensor/attribute/onerror/63aa3ccd4ea524bd5609c68e", .name = "onerror", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onerror\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "generic-sensor.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "Sensor/attribute/onreading/e0b3a7e20cb500c4b1d14b21", .name = "onreading", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onreading\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "generic-sensor.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "Sensor/attribute/timestamp/3a26df764563b94153a585e0", .name = "timestamp", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"timestamp\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = true, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "generic-sensor.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "Sensor/operation/start/0b35a611f1fd1f3fba6b5cc5", .name = "start", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"start\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "generic-sensor.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "Sensor/operation/stop/24464ed6f9d48a8e829f6eea", .name = "stop", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"stop\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "generic-sensor.idl", .source_line = 12, .structural_status = .integrated }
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
