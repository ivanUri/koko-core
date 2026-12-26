// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: orientation-event.idl:51
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/DeviceMotionEvent",
    .name = "DeviceMotionEvent",
    .kind = .interface,
    .specification = "EVENTS",
    .source_file = "orientation-event.idl",
    .source_line = 51,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "DeviceMotionEvent/attribute/acceleration/6ebbce50a7aa165e5ba17626", .name = "acceleration", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"acceleration\",\"static\":false,\"special\":[],\"type\":\"DeviceMotionEventAcceleration?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DeviceMotionEventAcceleration", .kind = .interface, .native_kind = .reference, .idl = "DeviceMotionEventAcceleration", .name = "DeviceMotionEventAcceleration", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "orientation-event.idl", .source_line = 53, .structural_status = .integrated },
        structural.Member{ .id = "DeviceMotionEvent/attribute/accelerationIncludingGravity/2c8e50eea723108596111ca6", .name = "accelerationIncludingGravity", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"accelerationIncludingGravity\",\"static\":false,\"special\":[],\"type\":\"DeviceMotionEventAcceleration?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DeviceMotionEventAcceleration", .kind = .interface, .native_kind = .reference, .idl = "DeviceMotionEventAcceleration", .name = "DeviceMotionEventAcceleration", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "orientation-event.idl", .source_line = 54, .structural_status = .integrated },
        structural.Member{ .id = "DeviceMotionEvent/attribute/interval/1edf33fb9504469c6bf8a82d", .name = "interval", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"interval\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "orientation-event.idl", .source_line = 56, .structural_status = .integrated },
        structural.Member{ .id = "DeviceMotionEvent/attribute/rotationRate/b811efaf420d9acfe41332bd", .name = "rotationRate", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"rotationRate\",\"static\":false,\"special\":[],\"type\":\"DeviceMotionEventRotationRate?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DeviceMotionEventRotationRate", .kind = .interface, .native_kind = .reference, .idl = "DeviceMotionEventRotationRate", .name = "DeviceMotionEventRotationRate", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "orientation-event.idl", .source_line = 55, .structural_status = .integrated },
        structural.Member{ .id = "DeviceMotionEvent/constructor/constructor/2b33ae004681e2fe08c44d63", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"DeviceMotionEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/DeviceMotionEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DeviceMotionEventInit", .name = "DeviceMotionEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "orientation-event.idl", .source_line = 52, .structural_status = .integrated },
        structural.Member{ .id = "DeviceMotionEvent/operation/requestPermission/5441893d9945d4176857ca1a", .name = "requestPermission", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"requestPermission\",\"static\":true,\"special\":[],\"type\":\"Promise<PermissionState>\",\"returnType\":\"Promise<PermissionState>\",\"arguments\":[]}", .static = true, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/enum/PermissionState", .kind = .enum, .native_kind = .enum, .idl = "PermissionState", .name = "PermissionState", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/enum/PermissionState", .kind = .enum, .native_kind = .enum, .idl = "PermissionState", .name = "PermissionState", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "orientation-event.idl", .source_line = 58, .structural_status = .integrated }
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
