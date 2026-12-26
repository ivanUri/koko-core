// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: push-api.idl:94
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PushSubscriptionChangeEvent",
    .name = "PushSubscriptionChangeEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "push-api.idl",
    .source_line = 94,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "ServiceWorker" },
    .secure_context = true,
    .inheritance = "ExtendableEvent",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PushSubscriptionChangeEvent/attribute/newSubscription/61fb4537d7e56ec2c3caffbf", .name = "newSubscription", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"newSubscription\",\"static\":false,\"special\":[],\"type\":\"PushSubscription?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PushSubscription", .kind = .interface, .native_kind = .reference, .idl = "PushSubscription", .name = "PushSubscription", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 96, .structural_status = .integrated },
        structural.Member{ .id = "PushSubscriptionChangeEvent/attribute/oldSubscription/8bcce4284863fb39d2a6ccc6", .name = "oldSubscription", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"oldSubscription\",\"static\":false,\"special\":[],\"type\":\"PushSubscription?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PushSubscription", .kind = .interface, .native_kind = .reference, .idl = "PushSubscription", .name = "PushSubscription", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 97, .structural_status = .integrated },
        structural.Member{ .id = "PushSubscriptionChangeEvent/constructor/constructor/37932ccc3f4dc516f83f2de7", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PushSubscriptionChangeEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/PushSubscriptionChangeEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PushSubscriptionChangeEventInit", .name = "PushSubscriptionChangeEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "push-api.idl", .source_line = 95, .structural_status = .integrated }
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
