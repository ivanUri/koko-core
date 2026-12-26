// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: gamepad.idl:26
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GamepadTouch",
    .name = "GamepadTouch",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "gamepad.idl",
    .source_line = 26,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/GamepadTouch/dictionary-member/position/00e0d0636c459a2393a4f99b", .name = "position", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"position\",\"static\":false,\"special\":[],\"type\":\"DOMPointReadOnly\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMPointReadOnly", .kind = .interface, .native_kind = .reference, .idl = "DOMPointReadOnly", .name = "DOMPointReadOnly", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "gamepad.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GamepadTouch/dictionary-member/surfaceDimensions/e842bed07873994357a92603", .name = "surfaceDimensions", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"surfaceDimensions\",\"static\":false,\"special\":[],\"type\":\"DOMRectReadOnly?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMRectReadOnly", .kind = .interface, .native_kind = .reference, .idl = "DOMRectReadOnly", .name = "DOMRectReadOnly", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "gamepad.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GamepadTouch/dictionary-member/surfaceId/585e1aceea71390cf2df0f63", .name = "surfaceId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"surfaceId\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "gamepad.idl", .source_line = 28, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/GamepadTouch/dictionary-member/touchId/5312c4c9ad40642c9ddbf8ce", .name = "touchId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"touchId\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "gamepad.idl", .source_line = 27, .structural_status = .integrated }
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
