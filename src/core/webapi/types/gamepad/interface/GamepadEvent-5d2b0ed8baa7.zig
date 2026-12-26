// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: gamepad.idl:75
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/GamepadEvent",
    .name = "GamepadEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "gamepad.idl",
    .source_line = 75,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "GamepadEvent/attribute/gamepad/b4cabf379f3a4916e5bf1082", .name = "gamepad", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"gamepad\",\"static\":false,\"special\":[],\"type\":\"Gamepad\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Gamepad", .kind = .interface, .native_kind = .reference, .idl = "Gamepad", .name = "Gamepad", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "gamepad.idl", .source_line = 77, .structural_status = .integrated },
        structural.Member{ .id = "GamepadEvent/constructor/constructor/aa0c25218aa6033ed3f98638", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"GamepadEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/GamepadEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "GamepadEventInit", .name = "GamepadEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "gamepad.idl", .source_line = 76, .structural_status = .integrated }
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
