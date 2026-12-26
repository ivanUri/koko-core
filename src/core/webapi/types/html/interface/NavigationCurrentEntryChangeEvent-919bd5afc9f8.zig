// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2110
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/NavigationCurrentEntryChangeEvent",
    .name = "NavigationCurrentEntryChangeEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2110,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "NavigationCurrentEntryChangeEvent/attribute/from/c84cb3c7b754287446483662", .name = "from", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"from\",\"static\":false,\"special\":[],\"type\":\"NavigationHistoryEntry\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/NavigationHistoryEntry", .kind = .interface, .native_kind = .reference, .idl = "NavigationHistoryEntry", .name = "NavigationHistoryEntry", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2114, .structural_status = .integrated },
        structural.Member{ .id = "NavigationCurrentEntryChangeEvent/attribute/navigationType/1a906b553255da1e94d90870", .name = "navigationType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"navigationType\",\"static\":false,\"special\":[],\"type\":\"NavigationType?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/NavigationType", .kind = .enum, .native_kind = .enum, .idl = "NavigationType", .name = "NavigationType", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2113, .structural_status = .integrated },
        structural.Member{ .id = "NavigationCurrentEntryChangeEvent/constructor/constructor/d60411a549285c16b1c6f48c", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"NavigationCurrentEntryChangeEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/NavigationCurrentEntryChangeEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "NavigationCurrentEntryChangeEventInit", .name = "NavigationCurrentEntryChangeEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 2111, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/event/NavigationCurrentEntryChangeEvent.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
