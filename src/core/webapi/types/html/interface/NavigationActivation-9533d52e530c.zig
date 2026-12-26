// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2031
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/NavigationActivation",
    .name = "NavigationActivation",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2031,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "NavigationActivation/attribute/entry/cb6cd6337ff31158ebadaddc", .name = "entry", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"entry\",\"static\":false,\"special\":[],\"type\":\"NavigationHistoryEntry\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/NavigationHistoryEntry", .kind = .interface, .native_kind = .reference, .idl = "NavigationHistoryEntry", .name = "NavigationHistoryEntry", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2033, .structural_status = .integrated },
        structural.Member{ .id = "NavigationActivation/attribute/from/c84cb3c7b754287446483662", .name = "from", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"from\",\"static\":false,\"special\":[],\"type\":\"NavigationHistoryEntry?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/NavigationHistoryEntry", .kind = .interface, .native_kind = .reference, .idl = "NavigationHistoryEntry", .name = "NavigationHistoryEntry", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2032, .structural_status = .integrated },
        structural.Member{ .id = "NavigationActivation/attribute/navigationType/1a906b553255da1e94d90870", .name = "navigationType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"navigationType\",\"static\":false,\"special\":[],\"type\":\"NavigationType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/NavigationType", .kind = .enum, .native_kind = .enum, .idl = "NavigationType", .name = "NavigationType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2034, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/navigation/NavigationActivation.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
