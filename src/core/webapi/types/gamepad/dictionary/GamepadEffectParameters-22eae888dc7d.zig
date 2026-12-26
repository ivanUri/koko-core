// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: gamepad.idl:59
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GamepadEffectParameters",
    .name = "GamepadEffectParameters",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "gamepad.idl",
    .source_line = 59,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GamepadEffectParameters/dictionary-member/duration/371eae08e149e4be42660f7b", .name = "duration", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"duration\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "gamepad.idl", .source_line = 60, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GamepadEffectParameters/dictionary-member/leftTrigger/ace7eee9122c15afcf5dcd91", .name = "leftTrigger", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"leftTrigger\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.0", .source_file = "gamepad.idl", .source_line = 64, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GamepadEffectParameters/dictionary-member/rightTrigger/3e909e3bf546d05f092c9e14", .name = "rightTrigger", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rightTrigger\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.0", .source_file = "gamepad.idl", .source_line = 65, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GamepadEffectParameters/dictionary-member/startDelay/1747fd926b2ad6d771c82691", .name = "startDelay", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"startDelay\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "gamepad.idl", .source_line = 61, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GamepadEffectParameters/dictionary-member/strongMagnitude/7993744143f4c45651a41635", .name = "strongMagnitude", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"strongMagnitude\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.0", .source_file = "gamepad.idl", .source_line = 62, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GamepadEffectParameters/dictionary-member/weakMagnitude/f11d96f51af6c6a735f6f209", .name = "weakMagnitude", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"weakMagnitude\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.0", .source_file = "gamepad.idl", .source_line = 63, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
