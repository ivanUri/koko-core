// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: gamepad.idl:80
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GamepadEventInit",
    .name = "GamepadEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "gamepad.idl",
    .source_line = 80,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/GamepadEventInit/dictionary-member/gamepad/c1d888a5c820eb76b62549b5", .name = "gamepad", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"gamepad\",\"static\":false,\"special\":[],\"type\":\"Gamepad?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Gamepad", .kind = .interface, .native_kind = .reference, .idl = "Gamepad", .name = "Gamepad", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "gamepad.idl", .source_line = 81, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
