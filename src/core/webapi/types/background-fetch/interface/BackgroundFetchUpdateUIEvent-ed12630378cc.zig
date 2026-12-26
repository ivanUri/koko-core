// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: background-fetch.idl:86
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/BackgroundFetchUpdateUIEvent",
    .name = "BackgroundFetchUpdateUIEvent",
    .kind = .interface,
    .specification = "FETCH",
    .source_file = "background-fetch.idl",
    .source_line = 86,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "ServiceWorker" },
    .secure_context = false,
    .inheritance = "BackgroundFetchEvent",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "BackgroundFetchUpdateUIEvent/constructor/constructor/1530b4a240f74beaf8544cbf", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"BackgroundFetchEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "init", .type = .{ .id = "webref/dictionary/BackgroundFetchEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "BackgroundFetchEventInit", .name = "BackgroundFetchEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "background-fetch.idl", .source_line = 87, .structural_status = .integrated },
        structural.Member{ .id = "BackgroundFetchUpdateUIEvent/operation/updateUI/a2e71733bed8ec062039e96a", .name = "updateUI", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"updateUI\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"BackgroundFetchUIOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/BackgroundFetchUIOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "BackgroundFetchUIOptions", .name = "BackgroundFetchUIOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "background-fetch.idl", .source_line = 88, .structural_status = .integrated }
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
