// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/InputDeviceCapabilities.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "InputDeviceCapabilities";
pub const definition_id = "webref/interface/InputDeviceCapabilities";
pub const owner = "src/core/webapi/modules/event/InputDeviceCapabilities.zig";
pub const missing_members = &.{
    structural.Member{ .id = "InputDeviceCapabilities/attribute/pointerMovementScrolls/826da614136be33462b9ff70", .name = "pointerMovementScrolls", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"pointerMovementScrolls\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/input-device-capabilities.json", .source_line = 0, .structural_status = .typed },
};

pub const unverified_members = &.{
    structural.Member{ .id = "InputDeviceCapabilities/attribute/firesTouchEvents/98e6667ac83753546816875f", .name = "firesTouchEvents", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"firesTouchEvents\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/input-device-capabilities.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "InputDeviceCapabilities/constructor/constructor/7c2f98c6c4ea5294a803608c", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"InputDeviceCapabilitiesInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "deviceInitDict", .type = .{ .id = "webref/dictionary/InputDeviceCapabilitiesInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "InputDeviceCapabilitiesInit", .name = "InputDeviceCapabilitiesInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/input-device-capabilities.json", .source_line = 0, .structural_status = .typed },
};
