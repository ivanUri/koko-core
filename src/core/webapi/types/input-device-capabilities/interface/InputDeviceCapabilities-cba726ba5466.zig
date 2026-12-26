// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: input-device-capabilities.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/InputDeviceCapabilities",
    .name = "InputDeviceCapabilities",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "input-device-capabilities.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "InputDeviceCapabilities/attribute/firesTouchEvents/98e6667ac83753546816875f", .name = "firesTouchEvents", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"firesTouchEvents\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "input-device-capabilities.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "InputDeviceCapabilities/attribute/pointerMovementScrolls/826da614136be33462b9ff70", .name = "pointerMovementScrolls", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"pointerMovementScrolls\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "input-device-capabilities.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "InputDeviceCapabilities/constructor/constructor/7c2f98c6c4ea5294a803608c", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"InputDeviceCapabilitiesInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "deviceInitDict", .type = .{ .id = "webref/dictionary/InputDeviceCapabilitiesInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "InputDeviceCapabilitiesInit", .name = "InputDeviceCapabilitiesInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "input-device-capabilities.idl", .source_line = 8, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/event/InputDeviceCapabilities.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
