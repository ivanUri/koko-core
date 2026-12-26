// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: push-api.idl:80
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PushEvent",
    .name = "PushEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "push-api.idl",
    .source_line = 80,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "ServiceWorker" },
    .secure_context = true,
    .inheritance = "ExtendableEvent",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PushEvent/attribute/data/93602bbe7988577ec200893a", .name = "data", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"PushMessageData?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PushMessageData", .kind = .interface, .native_kind = .reference, .idl = "PushMessageData", .name = "PushMessageData", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 82, .structural_status = .integrated },
        structural.Member{ .id = "PushEvent/attribute/notification/48b056e9f02bc9268701cfaf", .name = "notification", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"notification\",\"static\":false,\"special\":[],\"type\":\"Notification?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Notification", .kind = .interface, .native_kind = .reference, .idl = "Notification", .name = "Notification", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 83, .structural_status = .integrated },
        structural.Member{ .id = "PushEvent/constructor/constructor/c24ceec54293b465a37567bb", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PushEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/PushEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PushEventInit", .name = "PushEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "push-api.idl", .source_line = 81, .structural_status = .integrated }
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
