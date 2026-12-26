// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: push-api.idl:86
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PushEventInit",
    .name = "PushEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "push-api.idl",
    .source_line = 86,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "ExtendableEventInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/PushEventInit/dictionary-member/data/0a0aefb5e60282c9eb003100", .name = "data", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"PushMessageDataInit?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/PushMessageDataInit", .kind = .typedef, .native_kind = .typedef, .idl = "PushMessageDataInit", .name = "PushMessageDataInit", .nullable = true, .target = &.{ .id = "union/bfcddf393243867c832bd329", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "push-api.idl", .source_line = 87, .structural_status = .integrated }, structural.Member{ .id = "dictionary/PushEventInit/dictionary-member/notification/148e70ce24fa888553c664cd", .name = "notification", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"notification\",\"static\":false,\"special\":[],\"type\":\"Notification?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Notification", .kind = .interface, .native_kind = .reference, .idl = "Notification", .name = "Notification", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "push-api.idl", .source_line = 88, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
