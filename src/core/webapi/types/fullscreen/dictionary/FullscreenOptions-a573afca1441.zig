// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: fullscreen.idl:17
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/FullscreenOptions",
    .name = "FullscreenOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "fullscreen.idl",
    .source_line = 17,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/FullscreenOptions/dictionary-member/keyboardLock/caafb5ea35102a6cdcb24eb4", .name = "keyboardLock", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"keyboardLock\",\"static\":false,\"special\":[],\"type\":\"FullscreenKeyboardLock\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/FullscreenKeyboardLock", .kind = .enum, .native_kind = .enum, .idl = "FullscreenKeyboardLock", .name = "FullscreenKeyboardLock", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"none\"", .source_file = "fullscreen.idl", .source_line = 18, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FullscreenOptions/dictionary-member/navigationUI/baca810ce9ed42dab93d6b97", .name = "navigationUI", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"navigationUI\",\"static\":false,\"special\":[],\"type\":\"FullscreenNavigationUI\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/FullscreenNavigationUI", .kind = .enum, .native_kind = .enum, .idl = "FullscreenNavigationUI", .name = "FullscreenNavigationUI", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"auto\"", .source_file = "fullscreen.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FullscreenOptions/dictionary-member/screen/fbb0d67a99515022230a7c9e", .name = "screen", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"screen\",\"static\":false,\"special\":[],\"type\":\"ScreenDetailed\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/ScreenDetailed", .kind = .interface, .native_kind = .reference, .idl = "ScreenDetailed", .name = "ScreenDetailed", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-management.idl", .source_line = 53, .structural_status = .integrated }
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
