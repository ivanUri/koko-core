// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: gamepad.idl:40
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/GamepadHapticActuator",
    .name = "GamepadHapticActuator",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "gamepad.idl",
    .source_line = 40,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "GamepadHapticActuator/attribute/effects/0ae355e2405b3d63b5fc31d5", .name = "effects", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"effects\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<GamepadHapticEffectType>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .kind = .enum, .native_kind = .enum, .idl = "GamepadHapticEffectType", .name = "GamepadHapticEffectType", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "gamepad.idl", .source_line = 41, .structural_status = .integrated },
        .{ .id = "GamepadHapticActuator/operation/playEffect/86917482be7bfea30e50f7f1", .name = "playEffect", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"playEffect\",\"static\":false,\"special\":[],\"type\":\"Promise<GamepadHapticsResult>\",\"returnType\":\"Promise<GamepadHapticsResult>\",\"arguments\":[{\"type\":\"GamepadHapticEffectType\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"GamepadEffectParameters\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .enum, .native_kind = .enum, .idl = "GamepadHapticsResult", .name = "GamepadHapticsResult", .nullable = false } } }, .return_type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .enum, .native_kind = .enum, .idl = "GamepadHapticsResult", .name = "GamepadHapticsResult", .nullable = false } } }, .arguments = &.{ .{ .name = "type", .type = .{ .kind = .enum, .native_kind = .enum, .idl = "GamepadHapticEffectType", .name = "GamepadHapticEffectType", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "params", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "GamepadEffectParameters", .name = "GamepadEffectParameters", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "gamepad.idl", .source_line = 42, .structural_status = .integrated },
        .{ .id = "GamepadHapticActuator/operation/reset/8395ee4279772404605d1999", .name = "reset", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"reset\",\"static\":false,\"special\":[],\"type\":\"Promise<GamepadHapticsResult>\",\"returnType\":\"Promise<GamepadHapticsResult>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .enum, .native_kind = .enum, .idl = "GamepadHapticsResult", .name = "GamepadHapticsResult", .nullable = false } } }, .return_type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .enum, .native_kind = .enum, .idl = "GamepadHapticsResult", .name = "GamepadHapticsResult", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "gamepad.idl", .source_line = 46, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
