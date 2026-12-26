// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: push-api.idl:48
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PushSubscriptionKeys",
    .name = "PushSubscriptionKeys",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "push-api.idl",
    .source_line = 48,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PushSubscriptionKeys/dictionary-member/auth/63d2aae9fa87cf01681d6ecf", .name = "auth", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"auth\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 50, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PushSubscriptionKeys/dictionary-member/p256dh/b47186529fc0580b6a7d61df", .name = "p256dh", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"p256dh\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 49, .structural_status = .integrated }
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
