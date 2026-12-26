// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2022
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/NavigationTransition",
    .name = "NavigationTransition",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2022,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "NavigationTransition/attribute/committed/6b79602a51baeb2a0ffdb176", .name = "committed", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"committed\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2026, .structural_status = .integrated },
        structural.Member{ .id = "NavigationTransition/attribute/finished/2176e043a71c6d2d0e25fb2c", .name = "finished", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"finished\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2027, .structural_status = .integrated },
        structural.Member{ .id = "NavigationTransition/attribute/from/c84cb3c7b754287446483662", .name = "from", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"from\",\"static\":false,\"special\":[],\"type\":\"NavigationHistoryEntry\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/NavigationHistoryEntry", .kind = .interface, .native_kind = .reference, .idl = "NavigationHistoryEntry", .name = "NavigationHistoryEntry", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2024, .structural_status = .integrated },
        structural.Member{ .id = "NavigationTransition/attribute/navigationType/1a906b553255da1e94d90870", .name = "navigationType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"navigationType\",\"static\":false,\"special\":[],\"type\":\"NavigationType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/NavigationType", .kind = .enum, .native_kind = .enum, .idl = "NavigationType", .name = "NavigationType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2023, .structural_status = .integrated },
        structural.Member{ .id = "NavigationTransition/attribute/to/ce0c6072d79af341710a1c53", .name = "to", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"to\",\"static\":false,\"special\":[],\"type\":\"NavigationDestination\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/NavigationDestination", .kind = .interface, .native_kind = .reference, .idl = "NavigationDestination", .name = "NavigationDestination", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2025, .structural_status = .integrated }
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
