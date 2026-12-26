// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: gamepad.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Gamepad",
    .name = "Gamepad",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "gamepad.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Gamepad/attribute/axes/980e38c99e62fb97a2768152", .name = "axes", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"axes\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<double>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "gamepad.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "Gamepad/attribute/buttons/1cac9ddf5fedb19a72733a35", .name = "buttons", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"buttons\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<GamepadButton>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/GamepadButton", .kind = .interface, .native_kind = .reference, .idl = "GamepadButton", .name = "GamepadButton", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "gamepad.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "Gamepad/attribute/connected/b96a364ca4a2a52b80e8c3fc", .name = "connected", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"connected\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "gamepad.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "Gamepad/attribute/id/5e373901d658b7b57bee071e", .name = "id", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "gamepad.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "Gamepad/attribute/index/e19c095f1639521b204fdfe9", .name = "index", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"index\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "gamepad.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "Gamepad/attribute/mapping/dc486983f049bb156fc11b06", .name = "mapping", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"mapping\",\"static\":false,\"special\":[],\"type\":\"GamepadMappingType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GamepadMappingType", .kind = .enum, .native_kind = .enum, .idl = "GamepadMappingType", .name = "GamepadMappingType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "gamepad.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "Gamepad/attribute/timestamp/3a26df764563b94153a585e0", .name = "timestamp", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"timestamp\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "gamepad.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "Gamepad/attribute/touches/e5f3bb51603184ccb0a5e6d8", .name = "touches", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"touches\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<GamepadTouch>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/GamepadTouch", .kind = .dictionary, .native_kind = .dictionary, .idl = "GamepadTouch", .name = "GamepadTouch", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "gamepad.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "Gamepad/attribute/vibrationActuator/2995f273eba6cf8109624dbf", .name = "vibrationActuator", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"vibrationActuator\",\"static\":false,\"special\":[],\"type\":\"GamepadHapticActuator\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/GamepadHapticActuator", .kind = .interface, .native_kind = .reference, .idl = "GamepadHapticActuator", .name = "GamepadHapticActuator", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "gamepad.idl", .source_line = 16, .structural_status = .integrated }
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
