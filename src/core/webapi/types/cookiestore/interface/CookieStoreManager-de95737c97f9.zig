// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cookiestore.idl:63
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CookieStoreManager",
    .name = "CookieStoreManager",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "cookiestore.idl",
    .source_line = 63,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "ServiceWorker", "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CookieStoreManager/operation/getSubscriptions/6b955d8d39c6e9cf812daf99", .name = "getSubscriptions", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getSubscriptions\",\"static\":false,\"special\":[],\"type\":\"Promise<sequence<CookieStoreGetOptions>>\",\"returnType\":\"Promise<sequence<CookieStoreGetOptions>>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "cookiestore.idl", .source_line = 65, .structural_status = .integrated },
        structural.Member{ .id = "CookieStoreManager/operation/subscribe/bc162e555ea40a6cf41c7662", .name = "subscribe", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"subscribe\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"sequence<CookieStoreGetOptions>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{ .{ .name = "subscriptions", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/CookieStoreGetOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "CookieStoreGetOptions", .name = "CookieStoreGetOptions", .nullable = false } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "cookiestore.idl", .source_line = 64, .structural_status = .integrated },
        structural.Member{ .id = "CookieStoreManager/operation/unsubscribe/23cf4500d864db86b6532e60", .name = "unsubscribe", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"unsubscribe\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"sequence<CookieStoreGetOptions>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{ .{ .name = "subscriptions", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/CookieStoreGetOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "CookieStoreGetOptions", .name = "CookieStoreGetOptions", .nullable = false } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "cookiestore.idl", .source_line = 66, .structural_status = .integrated }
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
