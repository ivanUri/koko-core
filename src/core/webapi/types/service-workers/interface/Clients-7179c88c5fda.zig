// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: service-workers.idl:138
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Clients",
    .name = "Clients",
    .kind = .interface,
    .specification = "WORKERS",
    .source_file = "service-workers.idl",
    .source_line = 138,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "ServiceWorker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Clients/operation/claim/c357f517312d6d5b163dd74a", .name = "claim", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"claim\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 143, .structural_status = .integrated },
        structural.Member{ .id = "Clients/operation/get/8b5ba03cb20ee72d57220c62", .name = "get", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"get\",\"static\":false,\"special\":[],\"type\":\"Promise<(Client or undefined)>\",\"returnType\":\"Promise<(Client or undefined)>\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "union/5e5e3703e9ab23eb30c968ff", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "union/920bced580fb2b650c4979f8", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } }, .arguments = &.{ .{ .name = "id", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "service-workers.idl", .source_line = 140, .structural_status = .integrated },
        structural.Member{ .id = "Clients/operation/matchAll/3f2feb76b37d5750215e6fcb", .name = "matchAll", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"matchAll\",\"static\":false,\"special\":[],\"type\":\"Promise<FrozenArray<Client>>\",\"returnType\":\"Promise<FrozenArray<Client>>\",\"arguments\":[{\"type\":\"ClientQueryOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false } } }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/ClientQueryOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "ClientQueryOptions", .name = "ClientQueryOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "service-workers.idl", .source_line = 141, .structural_status = .integrated },
        structural.Member{ .id = "Clients/operation/openWindow/4b8a2f0a75d1fae5de80c424", .name = "openWindow", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"openWindow\",\"static\":false,\"special\":[],\"type\":\"Promise<WindowClient?>\",\"returnType\":\"Promise<WindowClient?>\",\"arguments\":[{\"type\":\"USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/WindowClient", .kind = .interface, .native_kind = .reference, .idl = "WindowClient", .name = "WindowClient", .nullable = true } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/WindowClient", .kind = .interface, .native_kind = .reference, .idl = "WindowClient", .name = "WindowClient", .nullable = true } } }, .arguments = &.{ .{ .name = "url", .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "service-workers.idl", .source_line = 142, .structural_status = .integrated }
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
