// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: screen-orientation.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ScreenOrientation",
    .name = "ScreenOrientation",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "screen-orientation.idl",
    .source_line = 11,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "ScreenOrientation/attribute/angle/72814c78e0d778b9438b7be3", .name = "angle", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"angle\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "screen-orientation.idl", .source_line = 15, .structural_status = .integrated },
        .{ .id = "ScreenOrientation/attribute/onchange/6691fb272de23bff31c272f5", .name = "onchange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onchange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = .{ .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "screen-orientation.idl", .source_line = 16, .structural_status = .integrated },
        .{ .id = "ScreenOrientation/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"OrientationType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .enum, .native_kind = .enum, .idl = "OrientationType", .name = "OrientationType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "screen-orientation.idl", .source_line = 14, .structural_status = .integrated },
        .{ .id = "ScreenOrientation/operation/lock/7bfc3eff2b1f159767ad8038", .name = "lock", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"lock\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"OrientationLockType\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{ .{ .name = "orientation", .type = .{ .kind = .enum, .native_kind = .enum, .idl = "OrientationLockType", .name = "OrientationLockType", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "screen-orientation.idl", .source_line = 12, .structural_status = .integrated },
        .{ .id = "ScreenOrientation/operation/unlock/d6f1b0da07a6cb069973a2e4", .name = "unlock", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"unlock\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "screen-orientation.idl", .source_line = 13, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/screen/Screen.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};
