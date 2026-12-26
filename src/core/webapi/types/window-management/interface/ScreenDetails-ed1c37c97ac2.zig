// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: window-management.idl:32
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ScreenDetails",
    .name = "ScreenDetails",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "window-management.idl",
    .source_line = 32,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ScreenDetails/attribute/currentScreen/6fe98cc88af0fb222c33b731", .name = "currentScreen", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"currentScreen\",\"static\":false,\"special\":[],\"type\":\"ScreenDetailed\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/ScreenDetailed", .kind = .interface, .native_kind = .reference, .idl = "ScreenDetailed", .name = "ScreenDetailed", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-management.idl", .source_line = 34, .structural_status = .integrated },
        structural.Member{ .id = "ScreenDetails/attribute/oncurrentscreenchange/900a12906dc2374eb4716174", .name = "oncurrentscreenchange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"oncurrentscreenchange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-management.idl", .source_line = 37, .structural_status = .integrated },
        structural.Member{ .id = "ScreenDetails/attribute/onscreenschange/ab82df9312bf216c28ffdc62", .name = "onscreenschange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onscreenschange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-management.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "ScreenDetails/attribute/screens/b70e4b94f63f5611aa6b19ee", .name = "screens", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"screens\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<ScreenDetailed>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/ScreenDetailed", .kind = .interface, .native_kind = .reference, .idl = "ScreenDetailed", .name = "ScreenDetailed", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-management.idl", .source_line = 33, .structural_status = .integrated }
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
