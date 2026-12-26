// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: background-fetch.idl:70
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/BackgroundFetchRecord",
    .name = "BackgroundFetchRecord",
    .kind = .interface,
    .specification = "FETCH",
    .source_file = "background-fetch.idl",
    .source_line = 70,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "BackgroundFetchRecord/attribute/request/5811b2b2aa769452e2ac538c", .name = "request", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"request\",\"static\":false,\"special\":[],\"type\":\"Request\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Request", .kind = .interface, .native_kind = .reference, .idl = "Request", .name = "Request", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "background-fetch.idl", .source_line = 71, .structural_status = .integrated },
        structural.Member{ .id = "BackgroundFetchRecord/attribute/responseReady/3c69733a81336a9a787a9669", .name = "responseReady", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"responseReady\",\"static\":false,\"special\":[],\"type\":\"Promise<Response>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/Response", .kind = .interface, .native_kind = .reference, .idl = "Response", .name = "Response", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "background-fetch.idl", .source_line = 72, .structural_status = .integrated }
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
