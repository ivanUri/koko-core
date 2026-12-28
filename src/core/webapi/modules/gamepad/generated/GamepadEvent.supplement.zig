// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/GamepadEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "GamepadEvent";
pub const definition_id = "webref/interface/GamepadEvent";
pub const owner = "src/core/webapi/modules/event/data/GamepadEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "GamepadEvent/attribute/gamepad/b4cabf379f3a4916e5bf1082", .name = "gamepad", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"gamepad\",\"static\":false,\"special\":[],\"type\":\"Gamepad\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Gamepad", .kind = .interface, .native_kind = .reference, .idl = "Gamepad", .name = "Gamepad", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/gamepad.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "GamepadEvent/constructor/constructor/aa0c25218aa6033ed3f98638", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"GamepadEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/GamepadEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "GamepadEventInit", .name = "GamepadEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/gamepad.json", .source_line = 0, .structural_status = .typed },
};
