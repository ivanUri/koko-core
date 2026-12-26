// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: window-controls-overlay.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WindowControlsOverlay",
    .name = "WindowControlsOverlay",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "window-controls-overlay.idl",
    .source_line = 12,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WindowControlsOverlay/attribute/ongeometrychange/27d97d4dab828fd0e095e5d9", .name = "ongeometrychange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ongeometrychange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-controls-overlay.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "WindowControlsOverlay/attribute/visible/d3ba5591ddddc0eee4680488", .name = "visible", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"visible\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-controls-overlay.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "WindowControlsOverlay/operation/getTitlebarAreaRect/bfb83ab879949de195ffba4d", .name = "getTitlebarAreaRect", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getTitlebarAreaRect\",\"static\":false,\"special\":[],\"type\":\"DOMRect\",\"returnType\":\"DOMRect\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMRect", .kind = .interface, .native_kind = .reference, .idl = "DOMRect", .name = "DOMRect", .nullable = false }, .return_type = .{ .id = "webref/interface/DOMRect", .kind = .interface, .native_kind = .reference, .idl = "DOMRect", .name = "DOMRect", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "window-controls-overlay.idl", .source_line = 14, .structural_status = .integrated }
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
