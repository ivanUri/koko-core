// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: service-workers.idl:236
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ExtendableMessageEventInit",
    .name = "ExtendableMessageEventInit",
    .kind = .dictionary,
    .specification = "WORKERS",
    .source_file = "service-workers.idl",
    .source_line = 236,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "ExtendableEventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ExtendableMessageEventInit/dictionary-member/data/0a0aefb5e60282c9eb003100", .name = "data", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "service-workers.idl", .source_line = 237, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ExtendableMessageEventInit/dictionary-member/lastEventId/8df5702ebebc735f368711aa", .name = "lastEventId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"lastEventId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "service-workers.idl", .source_line = 239, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ExtendableMessageEventInit/dictionary-member/origin/7658fa7f505d45417b8cc878", .name = "origin", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"origin\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "service-workers.idl", .source_line = 238, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ExtendableMessageEventInit/dictionary-member/ports/b581d5559a41c7edd16b773d", .name = "ports", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"ports\",\"static\":false,\"special\":[],\"type\":\"sequence<MessagePort>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/MessagePort", .kind = .interface, .native_kind = .reference, .idl = "MessagePort", .name = "MessagePort", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "service-workers.idl", .source_line = 241, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ExtendableMessageEventInit/operation/anonymous/864ce5dc32dc39c1d2a0558c", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(Client or ServiceWorker or MessagePort)?source=\",\"returnType\":\"(Client or ServiceWorker or MessagePort)?source=\",\"arguments\":[{\"type\":\"Client or ServiceWorker or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(Client or ServiceWorker or MessagePort)?source=", .kind = .external, .native_kind = .reference, .idl = "(Client or ServiceWorker or MessagePort)?source=", .name = "(Client or ServiceWorker or MessagePort)?source=", .nullable = false }, .return_type = .{ .id = "external/(Client or ServiceWorker or MessagePort)?source=", .kind = .external, .native_kind = .reference, .idl = "(Client or ServiceWorker or MessagePort)?source=", .name = "(Client or ServiceWorker or MessagePort)?source=", .nullable = false }, .arguments = &.{ .{ .name = "MessagePort", .type = .{ .id = "external/Client or ServiceWorker or", .kind = .external, .native_kind = .reference, .idl = "Client or ServiceWorker or", .name = "Client or ServiceWorker or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "service-workers.idl", .source_line = 240, .structural_status = .integrated }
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
