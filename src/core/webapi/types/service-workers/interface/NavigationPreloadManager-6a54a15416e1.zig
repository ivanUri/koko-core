// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: service-workers.idl:83
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/NavigationPreloadManager",
    .name = "NavigationPreloadManager",
    .kind = .interface,
    .specification = "WORKERS",
    .source_file = "service-workers.idl",
    .source_line = 83,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "NavigationPreloadManager/operation/disable/6f61710a44dbb88d96735966", .name = "disable", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"disable\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 85, .structural_status = .integrated },
        structural.Member{ .id = "NavigationPreloadManager/operation/enable/ebc811b0b9a77d0993370f4c", .name = "enable", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"enable\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 84, .structural_status = .integrated },
        structural.Member{ .id = "NavigationPreloadManager/operation/getState/715dc465c37b4876b71dd802", .name = "getState", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getState\",\"static\":false,\"special\":[],\"type\":\"Promise<NavigationPreloadState>\",\"returnType\":\"Promise<NavigationPreloadState>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/NavigationPreloadState", .kind = .dictionary, .native_kind = .dictionary, .idl = "NavigationPreloadState", .name = "NavigationPreloadState", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/NavigationPreloadState", .kind = .dictionary, .native_kind = .dictionary, .idl = "NavigationPreloadState", .name = "NavigationPreloadState", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 87, .structural_status = .integrated },
        structural.Member{ .id = "NavigationPreloadManager/operation/setHeaderValue/82e7f7a8bf65e1abe1f441cc", .name = "setHeaderValue", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"setHeaderValue\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"ByteString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{ .{ .name = "value", .type = .{ .id = "builtin/ByteString", .kind = .builtin, .native_kind = .string, .idl = "ByteString", .name = "ByteString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "service-workers.idl", .source_line = 86, .structural_status = .integrated }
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
