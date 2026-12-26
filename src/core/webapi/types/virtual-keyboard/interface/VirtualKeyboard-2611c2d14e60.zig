// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: virtual-keyboard.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/VirtualKeyboard",
    .name = "VirtualKeyboard",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "virtual-keyboard.idl",
    .source_line = 11,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "VirtualKeyboard/attribute/boundingRect/3b533e9fc24d539b6126f8f2", .name = "boundingRect", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"boundingRect\",\"static\":false,\"special\":[],\"type\":\"DOMRect\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMRect", .kind = .interface, .native_kind = .reference, .idl = "DOMRect", .name = "DOMRect", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "virtual-keyboard.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "VirtualKeyboard/attribute/ongeometrychange/27d97d4dab828fd0e095e5d9", .name = "ongeometrychange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ongeometrychange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "virtual-keyboard.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "VirtualKeyboard/attribute/overlaysContent/da013cbbb31b83d5d0a747cd", .name = "overlaysContent", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"overlaysContent\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "virtual-keyboard.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "VirtualKeyboard/operation/hide/2f97be36a924593b6bf9748d", .name = "hide", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"hide\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "virtual-keyboard.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "VirtualKeyboard/operation/show/f80783d7f0ed8890ff605d9a", .name = "show", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"show\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "virtual-keyboard.idl", .source_line = 12, .structural_status = .integrated }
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
