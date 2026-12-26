// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: push-api.idl:18
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PushManager",
    .name = "PushManager",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "push-api.idl",
    .source_line = 18,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PushManager/attribute/supportedContentEncodings/12914a0687e5a5a9ac145af1", .name = "supportedContentEncodings", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"supportedContentEncodings\",\"static\":true,\"special\":[],\"type\":\"FrozenArray<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = true, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "PushManager/operation/getSubscription/6798e61dfd704f28f75f759c", .name = "getSubscription", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getSubscription\",\"static\":false,\"special\":[],\"type\":\"Promise<PushSubscription?>\",\"returnType\":\"Promise<PushSubscription?>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/PushSubscription", .kind = .interface, .native_kind = .reference, .idl = "PushSubscription", .name = "PushSubscription", .nullable = true } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/PushSubscription", .kind = .interface, .native_kind = .reference, .idl = "PushSubscription", .name = "PushSubscription", .nullable = true } } }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 22, .structural_status = .integrated },
        structural.Member{ .id = "PushManager/operation/permissionState/bcc43f470403505199e75a82", .name = "permissionState", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"permissionState\",\"static\":false,\"special\":[],\"type\":\"Promise<PermissionState>\",\"returnType\":\"Promise<PermissionState>\",\"arguments\":[{\"type\":\"PushSubscriptionOptionsInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/enum/PermissionState", .kind = .enum, .native_kind = .enum, .idl = "PermissionState", .name = "PermissionState", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/enum/PermissionState", .kind = .enum, .native_kind = .enum, .idl = "PermissionState", .name = "PermissionState", .nullable = false } } }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/PushSubscriptionOptionsInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PushSubscriptionOptionsInit", .name = "PushSubscriptionOptionsInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "push-api.idl", .source_line = 23, .structural_status = .integrated },
        structural.Member{ .id = "PushManager/operation/subscribe/fcaefea11b2673c168195a82", .name = "subscribe", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"subscribe\",\"static\":false,\"special\":[],\"type\":\"Promise<PushSubscription>\",\"returnType\":\"Promise<PushSubscription>\",\"arguments\":[{\"type\":\"PushSubscriptionOptionsInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/PushSubscription", .kind = .interface, .native_kind = .reference, .idl = "PushSubscription", .name = "PushSubscription", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/PushSubscription", .kind = .interface, .native_kind = .reference, .idl = "PushSubscription", .name = "PushSubscription", .nullable = false } } }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/PushSubscriptionOptionsInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PushSubscriptionOptionsInit", .name = "PushSubscriptionOptionsInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "push-api.idl", .source_line = 21, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/html/navigator_extras.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
