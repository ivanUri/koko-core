// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: push-api.idl:100
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PushSubscriptionChangeEventInit",
    .name = "PushSubscriptionChangeEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "push-api.idl",
    .source_line = 100,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "ExtendableEventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PushSubscriptionChangeEventInit/dictionary-member/newSubscription/4b7d2aef5083ef004e435c4e", .name = "newSubscription", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"newSubscription\",\"static\":false,\"special\":[],\"type\":\"PushSubscription?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PushSubscription", .kind = .interface, .native_kind = .reference, .idl = "PushSubscription", .name = "PushSubscription", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "push-api.idl", .source_line = 101, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PushSubscriptionChangeEventInit/dictionary-member/oldSubscription/e61ba9e7232fe6347bb39afe", .name = "oldSubscription", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"oldSubscription\",\"static\":false,\"special\":[],\"type\":\"PushSubscription?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PushSubscription", .kind = .interface, .native_kind = .reference, .idl = "PushSubscription", .name = "PushSubscription", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "push-api.idl", .source_line = 102, .structural_status = .integrated }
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
