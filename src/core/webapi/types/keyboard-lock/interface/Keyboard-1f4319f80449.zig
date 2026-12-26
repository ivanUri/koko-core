// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: keyboard-lock.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Keyboard",
    .name = "Keyboard",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "keyboard-lock.idl",
    .source_line = 11,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Keyboard/attribute/onlayoutchange/2adf4bca894ac5b4aefb3b9e", .name = "onlayoutchange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onlayoutchange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "keyboard-map.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "Keyboard/operation/getLayoutMap/66c5011b1018c8d03022e0fb", .name = "getLayoutMap", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getLayoutMap\",\"static\":false,\"special\":[],\"type\":\"Promise<KeyboardLayoutMap>\",\"returnType\":\"Promise<KeyboardLayoutMap>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/KeyboardLayoutMap", .kind = .interface, .native_kind = .reference, .idl = "KeyboardLayoutMap", .name = "KeyboardLayoutMap", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/KeyboardLayoutMap", .kind = .interface, .native_kind = .reference, .idl = "KeyboardLayoutMap", .name = "KeyboardLayoutMap", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "keyboard-map.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "Keyboard/operation/lock/4ac6244da8a1c02f56215ceb", .name = "lock", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"lock\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"sequence<DOMString>\",\"optional\":true,\"variadic\":false,\"default\":\"[]\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{ .{ .name = "keyCodes", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .optional = true, .variadic = false, .default_value = "[]", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "keyboard-lock.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "Keyboard/operation/unlock/d6f1b0da07a6cb069973a2e4", .name = "unlock", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"unlock\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "keyboard-lock.idl", .source_line = 13, .structural_status = .integrated }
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
