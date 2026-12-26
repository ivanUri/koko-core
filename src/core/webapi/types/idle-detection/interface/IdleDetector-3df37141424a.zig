// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: idle-detection.idl:24
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/IdleDetector",
    .name = "IdleDetector",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "idle-detection.idl",
    .source_line = 24,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "Window" },
    .secure_context = true,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "IdleDetector/attribute/onchange/6691fb272de23bff31c272f5", .name = "onchange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onchange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idle-detection.idl", .source_line = 28, .structural_status = .integrated },
        structural.Member{ .id = "IdleDetector/attribute/screenState/49f5f1c3da61cbb09d5b2806", .name = "screenState", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"screenState\",\"static\":false,\"special\":[],\"type\":\"ScreenIdleState?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ScreenIdleState", .kind = .enum, .native_kind = .enum, .idl = "ScreenIdleState", .name = "ScreenIdleState", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idle-detection.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "IdleDetector/attribute/userState/177c70d9f3cc2cbc7e7639f1", .name = "userState", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"userState\",\"static\":false,\"special\":[],\"type\":\"UserIdleState?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/UserIdleState", .kind = .enum, .native_kind = .enum, .idl = "UserIdleState", .name = "UserIdleState", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idle-detection.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "IdleDetector/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idle-detection.idl", .source_line = 25, .structural_status = .integrated },
        structural.Member{ .id = "IdleDetector/operation/requestPermission/5441893d9945d4176857ca1a", .name = "requestPermission", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"requestPermission\",\"static\":true,\"special\":[],\"type\":\"Promise<PermissionState>\",\"returnType\":\"Promise<PermissionState>\",\"arguments\":[]}", .static = true, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/enum/PermissionState", .kind = .enum, .native_kind = .enum, .idl = "PermissionState", .name = "PermissionState", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/enum/PermissionState", .kind = .enum, .native_kind = .enum, .idl = "PermissionState", .name = "PermissionState", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "idle-detection.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "IdleDetector/operation/start/dc66b3d5fceecea0ebd4f4ba", .name = "start", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"start\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"IdleOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/IdleOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "IdleOptions", .name = "IdleOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idle-detection.idl", .source_line = 30, .structural_status = .integrated }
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
