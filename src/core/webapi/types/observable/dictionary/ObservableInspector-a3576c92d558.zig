// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: observable.idl:34
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ObservableInspector",
    .name = "ObservableInspector",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "observable.idl",
    .source_line = 34,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ObservableInspector/dictionary-member/abort/b98cd913495a75cf8bff936e", .name = "abort", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"abort\",\"static\":false,\"special\":[],\"type\":\"ObservableInspectorAbortHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/ObservableInspectorAbortHandler", .kind = .callback, .native_kind = .callback, .idl = "ObservableInspectorAbortHandler", .name = "ObservableInspectorAbortHandler", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "observable.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ObservableInspector/dictionary-member/complete/92e8c69a1280a58fa3a5f4fc", .name = "complete", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"complete\",\"static\":false,\"special\":[],\"type\":\"VoidFunction\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/VoidFunction", .kind = .callback, .native_kind = .callback, .idl = "VoidFunction", .name = "VoidFunction", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "observable.idl", .source_line = 37, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ObservableInspector/dictionary-member/error/4ee846e3f378f820c897f6ae", .name = "error", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"error\",\"static\":false,\"special\":[],\"type\":\"ObservableSubscriptionCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/ObservableSubscriptionCallback", .kind = .callback, .native_kind = .callback, .idl = "ObservableSubscriptionCallback", .name = "ObservableSubscriptionCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "observable.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ObservableInspector/dictionary-member/next/4e5a1842e6e366e62b07ea05", .name = "next", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"next\",\"static\":false,\"special\":[],\"type\":\"ObservableSubscriptionCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/ObservableSubscriptionCallback", .kind = .callback, .native_kind = .callback, .idl = "ObservableSubscriptionCallback", .name = "ObservableSubscriptionCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "observable.idl", .source_line = 35, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ObservableInspector/dictionary-member/subscribe/87244894469fb6fb7b6bb01d", .name = "subscribe", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"subscribe\",\"static\":false,\"special\":[],\"type\":\"VoidFunction\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/VoidFunction", .kind = .callback, .native_kind = .callback, .idl = "VoidFunction", .name = "VoidFunction", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "observable.idl", .source_line = 39, .structural_status = .integrated }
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
