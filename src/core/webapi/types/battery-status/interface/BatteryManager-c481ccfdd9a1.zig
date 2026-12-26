// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: battery-status.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/BatteryManager",
    .name = "BatteryManager",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "battery-status.idl",
    .source_line = 12,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "BatteryManager/attribute/charging/90d228fba68e558b1cce0e10", .name = "charging", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"charging\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "battery-status.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "BatteryManager/attribute/chargingTime/94e182a123351581678a9db2", .name = "chargingTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"chargingTime\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "battery-status.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "BatteryManager/attribute/dischargingTime/096c38c42886a18f72303cf1", .name = "dischargingTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"dischargingTime\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "battery-status.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "BatteryManager/attribute/level/42330a5eda50ce1fddb818a3", .name = "level", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"level\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "battery-status.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "BatteryManager/attribute/onchargingchange/223fcdccd7580e7cd509f329", .name = "onchargingchange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onchargingchange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "battery-status.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "BatteryManager/attribute/onchargingtimechange/4d1e95d4146db6368a2089db", .name = "onchargingtimechange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onchargingtimechange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "battery-status.idl", .source_line = 18, .structural_status = .integrated },
        structural.Member{ .id = "BatteryManager/attribute/ondischargingtimechange/a811490d0b82ab96efa34569", .name = "ondischargingtimechange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ondischargingtimechange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "battery-status.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "BatteryManager/attribute/onlevelchange/11e68d28bb8127da0c79c35c", .name = "onlevelchange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onlevelchange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "battery-status.idl", .source_line = 20, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/battery-status/BatteryManager.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
