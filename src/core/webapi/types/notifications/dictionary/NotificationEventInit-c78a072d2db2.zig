// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: notifications.idl:94
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/NotificationEventInit",
    .name = "NotificationEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "notifications.idl",
    .source_line = 94,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "ExtendableEventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/NotificationEventInit/dictionary-member/action/d59b4ee948ad9815da8d12df", .name = "action", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"action\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "notifications.idl", .source_line = 96, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/NotificationEventInit/dictionary-member/notification/148e70ce24fa888553c664cd", .name = "notification", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"notification\",\"static\":false,\"special\":[],\"type\":\"Notification\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/Notification", .kind = .interface, .native_kind = .reference, .idl = "Notification", .name = "Notification", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "notifications.idl", .source_line = 95, .structural_status = .integrated }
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
