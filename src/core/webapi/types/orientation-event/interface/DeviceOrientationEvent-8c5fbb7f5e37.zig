// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: orientation-event.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/DeviceOrientationEvent",
    .name = "DeviceOrientationEvent",
    .kind = .interface,
    .specification = "EVENTS",
    .source_file = "orientation-event.idl",
    .source_line = 11,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "DeviceOrientationEvent/attribute/absolute/15ff61c30af012abd5d6e514", .name = "absolute", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"absolute\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "orientation-event.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "DeviceOrientationEvent/attribute/alpha/780987f333aec2fa13e9724d", .name = "alpha", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"alpha\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "orientation-event.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "DeviceOrientationEvent/attribute/beta/f7f6c4cf1b9b45d07f3827e2", .name = "beta", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"beta\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "orientation-event.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "DeviceOrientationEvent/attribute/gamma/336af91a12d33d7366c8f2bb", .name = "gamma", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"gamma\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "orientation-event.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "DeviceOrientationEvent/constructor/constructor/efafe4a5565f1077bca7eb49", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"DeviceOrientationEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/DeviceOrientationEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DeviceOrientationEventInit", .name = "DeviceOrientationEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "orientation-event.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "DeviceOrientationEvent/operation/requestPermission/8559eb5818073a6aa2d4d07f", .name = "requestPermission", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"requestPermission\",\"static\":true,\"special\":[],\"type\":\"Promise<PermissionState>\",\"returnType\":\"Promise<PermissionState>\",\"arguments\":[{\"type\":\"boolean\",\"optional\":true,\"variadic\":false,\"default\":\"false\",\"extendedAttributes\":[]}]}", .static = true, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/enum/PermissionState", .kind = .enum, .native_kind = .enum, .idl = "PermissionState", .name = "PermissionState", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/enum/PermissionState", .kind = .enum, .native_kind = .enum, .idl = "PermissionState", .name = "PermissionState", .nullable = false } } }, .arguments = &.{ .{ .name = "absolute", .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .optional = true, .variadic = false, .default_value = "false", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "orientation-event.idl", .source_line = 18, .structural_status = .integrated }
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
