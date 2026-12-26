// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: background-fetch.idl:18
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/BackgroundFetchManager",
    .name = "BackgroundFetchManager",
    .kind = .interface,
    .specification = "FETCH",
    .source_file = "background-fetch.idl",
    .source_line = 18,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "BackgroundFetchManager/operation/fetch/52a921efdedaf7b6610f91b7", .name = "fetch", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"fetch\",\"static\":false,\"special\":[],\"type\":\"Promise<BackgroundFetchRegistration>\",\"returnType\":\"Promise<BackgroundFetchRegistration>\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"(RequestInfo or sequence<RequestInfo>)\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"BackgroundFetchOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/BackgroundFetchRegistration", .kind = .interface, .native_kind = .reference, .idl = "BackgroundFetchRegistration", .name = "BackgroundFetchRegistration", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/BackgroundFetchRegistration", .kind = .interface, .native_kind = .reference, .idl = "BackgroundFetchRegistration", .name = "BackgroundFetchRegistration", .nullable = false } } }, .arguments = &.{ .{ .name = "id", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "requests", .type = .{ .id = "union/e3c86e5245bfa66949660556", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/typedef/RequestInfo", .kind = .typedef, .native_kind = .typedef, .idl = "RequestInfo", .name = "RequestInfo", .nullable = false, .target = &.{ .id = "union/72100030f813eea7f29a98e5", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/BackgroundFetchOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "BackgroundFetchOptions", .name = "BackgroundFetchOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "background-fetch.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "BackgroundFetchManager/operation/get/8b5ba03cb20ee72d57220c62", .name = "get", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"get\",\"static\":false,\"special\":[],\"type\":\"Promise<BackgroundFetchRegistration?>\",\"returnType\":\"Promise<BackgroundFetchRegistration?>\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/BackgroundFetchRegistration", .kind = .interface, .native_kind = .reference, .idl = "BackgroundFetchRegistration", .name = "BackgroundFetchRegistration", .nullable = true } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/BackgroundFetchRegistration", .kind = .interface, .native_kind = .reference, .idl = "BackgroundFetchRegistration", .name = "BackgroundFetchRegistration", .nullable = true } } }, .arguments = &.{ .{ .name = "id", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "background-fetch.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "BackgroundFetchManager/operation/getIds/da32809ec697842ff938447b", .name = "getIds", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getIds\",\"static\":false,\"special\":[],\"type\":\"Promise<sequence<DOMString>>\",\"returnType\":\"Promise<sequence<DOMString>>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "background-fetch.idl", .source_line = 21, .structural_status = .integrated }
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
