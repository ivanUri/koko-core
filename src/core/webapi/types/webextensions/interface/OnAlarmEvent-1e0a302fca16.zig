// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webextensions.idl:39
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/OnAlarmEvent",
    .name = "OnAlarmEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webextensions.idl",
    .source_line = 39,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "OnAlarmEvent/operation/addListener/13ea67c441bae3afd66f602d", .name = "addListener", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"addListener\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"AlarmListener\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "listener", .type = .{ .id = "webref/callback/AlarmListener", .kind = .callback, .native_kind = .callback, .idl = "AlarmListener", .name = "AlarmListener", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webextensions.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "OnAlarmEvent/operation/hasListener/677a73dcaed1738ff45fe642", .name = "hasListener", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"hasListener\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":\"boolean\",\"arguments\":[{\"type\":\"AlarmListener\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .arguments = &.{ .{ .name = "listener", .type = .{ .id = "webref/callback/AlarmListener", .kind = .callback, .native_kind = .callback, .idl = "AlarmListener", .name = "AlarmListener", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webextensions.idl", .source_line = 42, .structural_status = .integrated },
        structural.Member{ .id = "OnAlarmEvent/operation/removeListener/a79787edb599c830286da96c", .name = "removeListener", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"removeListener\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"AlarmListener\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "listener", .type = .{ .id = "webref/callback/AlarmListener", .kind = .callback, .native_kind = .callback, .idl = "AlarmListener", .name = "AlarmListener", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webextensions.idl", .source_line = 41, .structural_status = .integrated }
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
