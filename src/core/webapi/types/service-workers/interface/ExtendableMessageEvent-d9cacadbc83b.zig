// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: service-workers.idl:227
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ExtendableMessageEvent",
    .name = "ExtendableMessageEvent",
    .kind = .interface,
    .specification = "WORKERS",
    .source_file = "service-workers.idl",
    .source_line = 227,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "ServiceWorker" },
    .secure_context = false,
    .inheritance = "ExtendableEvent",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ExtendableMessageEvent/attribute/data/93602bbe7988577ec200893a", .name = "data", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 229, .structural_status = .integrated },
        structural.Member{ .id = "ExtendableMessageEvent/attribute/lastEventId/47534830d82857d9a429de08", .name = "lastEventId", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"lastEventId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 231, .structural_status = .integrated },
        structural.Member{ .id = "ExtendableMessageEvent/attribute/origin/9d7a73d5f327225eca4b0022", .name = "origin", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"origin\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 230, .structural_status = .integrated },
        structural.Member{ .id = "ExtendableMessageEvent/attribute/ports/6aa1ba473f0b76848ca7df81", .name = "ports", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ports\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<MessagePort>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/MessagePort", .kind = .interface, .native_kind = .reference, .idl = "MessagePort", .name = "MessagePort", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 233, .structural_status = .integrated },
        structural.Member{ .id = "ExtendableMessageEvent/attribute/source/7b0acc7872f99d5c18a4a47b", .name = "source", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"source\",\"static\":false,\"special\":[],\"type\":\"(Client or ServiceWorker or MessagePort)?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "union/49fd6df43a4c9722ebebb1ea", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = true, .children = &.{ .{ .id = "webref/interface/Client", .kind = .interface, .native_kind = .reference, .idl = "Client", .name = "Client", .nullable = false }, .{ .id = "webref/interface/ServiceWorker", .kind = .interface, .native_kind = .reference, .idl = "ServiceWorker", .name = "ServiceWorker", .nullable = false }, .{ .id = "webref/interface/MessagePort", .kind = .interface, .native_kind = .reference, .idl = "MessagePort", .name = "MessagePort", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 232, .structural_status = .integrated },
        structural.Member{ .id = "ExtendableMessageEvent/constructor/constructor/ac64c13b03c28a15a0c91e0e", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"ExtendableMessageEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/ExtendableMessageEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "ExtendableMessageEventInit", .name = "ExtendableMessageEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "service-workers.idl", .source_line = 228, .structural_status = .integrated }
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
