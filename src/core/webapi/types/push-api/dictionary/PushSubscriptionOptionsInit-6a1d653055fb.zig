// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: push-api.idl:32
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PushSubscriptionOptionsInit",
    .name = "PushSubscriptionOptionsInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "push-api.idl",
    .source_line = 32,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PushSubscriptionOptionsInit/dictionary-member/userVisibleOnly/b9038b35ca8afdd1a49c73a9", .name = "userVisibleOnly", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"userVisibleOnly\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "push-api.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PushSubscriptionOptionsInit/operation/anonymous/eb383c6d0f72dc59742d681c", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(BufferSource or DOMString)?applicationServerKey=\",\"returnType\":\"(BufferSource or DOMString)?applicationServerKey=\",\"arguments\":[{\"type\":\"BufferSource or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(BufferSource or DOMString)?applicationServerKey=", .kind = .external, .native_kind = .reference, .idl = "(BufferSource or DOMString)?applicationServerKey=", .name = "(BufferSource or DOMString)?applicationServerKey=", .nullable = false }, .return_type = .{ .id = "external/(BufferSource or DOMString)?applicationServerKey=", .kind = .external, .native_kind = .reference, .idl = "(BufferSource or DOMString)?applicationServerKey=", .name = "(BufferSource or DOMString)?applicationServerKey=", .nullable = false }, .arguments = &.{ .{ .name = "DOMString", .type = .{ .id = "external/BufferSource or", .kind = .external, .native_kind = .reference, .idl = "BufferSource or", .name = "BufferSource or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "push-api.idl", .source_line = 34, .structural_status = .integrated }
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
