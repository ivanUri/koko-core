// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: notifications.idl:87
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/NotificationEvent",
    .name = "NotificationEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "notifications.idl",
    .source_line = 87,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "ServiceWorker" },
    .secure_context = false,
    .inheritance = "ExtendableEvent",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "NotificationEvent/attribute/action/689e40c68823dc42e2ef53cf", .name = "action", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"action\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "notifications.idl", .source_line = 91, .structural_status = .integrated },
        .{ .id = "NotificationEvent/attribute/notification/48b056e9f02bc9268701cfaf", .name = "notification", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"notification\",\"static\":false,\"special\":[],\"type\":\"Notification\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "Notification", .name = "Notification", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "notifications.idl", .source_line = 90, .structural_status = .integrated },
        .{ .id = "NotificationEvent/constructor/constructor/6f1a01acfd13286c97dc8bd8", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"NotificationEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "NotificationEventInit", .name = "NotificationEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "notifications.idl", .source_line = 88, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
