// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: service-workers.idl:122
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WindowClient",
    .name = "WindowClient",
    .kind = .interface,
    .specification = "WORKERS",
    .source_file = "service-workers.idl",
    .source_line = 122,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "ServiceWorker" },
    .secure_context = false,
    .inheritance = "Client",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WindowClient/attribute/ancestorOrigins/de47a280b78e314fbb2e99ba", .name = "ancestorOrigins", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ancestorOrigins\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<USVString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 125, .structural_status = .integrated },
        structural.Member{ .id = "WindowClient/attribute/focused/662edc633d0e0dfbe8a86170", .name = "focused", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"focused\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 124, .structural_status = .integrated },
        structural.Member{ .id = "WindowClient/attribute/visibilityState/9f0db231720701ecf91bb11b", .name = "visibilityState", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"visibilityState\",\"static\":false,\"special\":[],\"type\":\"DocumentVisibilityState\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/DocumentVisibilityState", .kind = .enum, .native_kind = .enum, .idl = "DocumentVisibilityState", .name = "DocumentVisibilityState", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 123, .structural_status = .integrated },
        structural.Member{ .id = "WindowClient/operation/focus/fa26aee2671cd9080207ccc7", .name = "focus", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"focus\",\"static\":false,\"special\":[],\"type\":\"Promise<WindowClient>\",\"returnType\":\"Promise<WindowClient>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/WindowClient", .kind = .interface, .native_kind = .reference, .idl = "WindowClient", .name = "WindowClient", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/WindowClient", .kind = .interface, .native_kind = .reference, .idl = "WindowClient", .name = "WindowClient", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 126, .structural_status = .integrated },
        structural.Member{ .id = "WindowClient/operation/navigate/4eab44d264340367b0ddf1a0", .name = "navigate", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"navigate\",\"static\":false,\"special\":[],\"type\":\"Promise<WindowClient?>\",\"returnType\":\"Promise<WindowClient?>\",\"arguments\":[{\"type\":\"USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/WindowClient", .kind = .interface, .native_kind = .reference, .idl = "WindowClient", .name = "WindowClient", .nullable = true } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/WindowClient", .kind = .interface, .native_kind = .reference, .idl = "WindowClient", .name = "WindowClient", .nullable = true } } }, .arguments = &.{ .{ .name = "url", .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "service-workers.idl", .source_line = 127, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
