// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: service-workers.idl:217
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/FetchEventInit",
    .name = "FetchEventInit",
    .kind = .dictionary,
    .specification = "WORKERS",
    .source_file = "service-workers.idl",
    .source_line = 217,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "ExtendableEventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/FetchEventInit/dictionary-member/clientId/de15d22affb66295a041165d", .name = "clientId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"clientId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "service-workers.idl", .source_line = 220, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FetchEventInit/dictionary-member/handled/08f91acf6a2ead07151978d5", .name = "handled", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"handled\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 223, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FetchEventInit/dictionary-member/preloadResponse/9a148036c7ae1acfedcbaa38", .name = "preloadResponse", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"preloadResponse\",\"static\":false,\"special\":[],\"type\":\"Promise<any>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 219, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FetchEventInit/dictionary-member/replacesClientId/707ab2bb5e7e41a596de2c79", .name = "replacesClientId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"replacesClientId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "service-workers.idl", .source_line = 222, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FetchEventInit/dictionary-member/request/19fe33a00dfe1802c32aaea6", .name = "request", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"request\",\"static\":false,\"special\":[],\"type\":\"Request\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/Request", .kind = .interface, .native_kind = .reference, .idl = "Request", .name = "Request", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 218, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FetchEventInit/dictionary-member/resultingClientId/f469e6dd567e104084b95370", .name = "resultingClientId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"resultingClientId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "service-workers.idl", .source_line = 221, .structural_status = .integrated }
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
