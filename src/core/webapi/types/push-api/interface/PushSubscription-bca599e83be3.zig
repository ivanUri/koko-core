// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: push-api.idl:38
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PushSubscription",
    .name = "PushSubscription",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "push-api.idl",
    .source_line = 38,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PushSubscription/attribute/endpoint/b4137c07551006a2c64bb055", .name = "endpoint", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"endpoint\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 39, .structural_status = .integrated },
        structural.Member{ .id = "PushSubscription/attribute/expirationTime/5f1d01f2115b7857f9c2ff30", .name = "expirationTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"expirationTime\",\"static\":false,\"special\":[],\"type\":\"EpochTimeStamp?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EpochTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "EpochTimeStamp", .name = "EpochTimeStamp", .nullable = true, .target = &.{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "PushSubscription/attribute/options/f15c3cdebd0414bfa30eebe0", .name = "options", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"options\",\"static\":false,\"special\":[],\"type\":\"PushSubscriptionOptions\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PushSubscriptionOptions", .kind = .interface, .native_kind = .reference, .idl = "PushSubscriptionOptions", .name = "PushSubscriptionOptions", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 41, .structural_status = .integrated },
        structural.Member{ .id = "PushSubscription/operation/getKey/e9a25e2557af34745f675daf", .name = "getKey", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getKey\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer?\",\"returnType\":\"ArrayBuffer?\",\"arguments\":[{\"type\":\"PushEncryptionKeyName\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = true }, .return_type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = true }, .arguments = &.{ .{ .name = "name", .type = .{ .id = "webref/enum/PushEncryptionKeyName", .kind = .enum, .native_kind = .enum, .idl = "PushEncryptionKeyName", .name = "PushEncryptionKeyName", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "push-api.idl", .source_line = 42, .structural_status = .integrated },
        structural.Member{ .id = "PushSubscription/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"PushSubscriptionJSON\",\"returnType\":\"PushSubscriptionJSON\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/PushSubscriptionJSON", .kind = .dictionary, .native_kind = .dictionary, .idl = "PushSubscriptionJSON", .name = "PushSubscriptionJSON", .nullable = false }, .return_type = .{ .id = "webref/dictionary/PushSubscriptionJSON", .kind = .dictionary, .native_kind = .dictionary, .idl = "PushSubscriptionJSON", .name = "PushSubscriptionJSON", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 45, .structural_status = .integrated },
        structural.Member{ .id = "PushSubscription/operation/unsubscribe/d9b27d8c30c64d75dff73242", .name = "unsubscribe", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"unsubscribe\",\"static\":false,\"special\":[],\"type\":\"Promise<boolean>\",\"returnType\":\"Promise<boolean>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 43, .structural_status = .integrated }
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
