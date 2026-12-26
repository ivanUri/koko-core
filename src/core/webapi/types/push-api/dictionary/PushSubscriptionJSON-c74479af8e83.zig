// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: push-api.idl:53
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PushSubscriptionJSON",
    .name = "PushSubscriptionJSON",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "push-api.idl",
    .source_line = 53,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PushSubscriptionJSON/dictionary-member/endpoint/8eafeb8d087433837f20d566", .name = "endpoint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"endpoint\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 54, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PushSubscriptionJSON/dictionary-member/expirationTime/c3b44ac7b930f6c49803ece1", .name = "expirationTime", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"expirationTime\",\"static\":false,\"special\":[],\"type\":\"EpochTimeStamp?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EpochTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "EpochTimeStamp", .name = "EpochTimeStamp", .nullable = true, .target = &.{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "push-api.idl", .source_line = 55, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PushSubscriptionJSON/dictionary-member/keys/615d2618b2ffc327541a6758", .name = "keys", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"keys\",\"static\":false,\"special\":[],\"type\":\"PushSubscriptionKeys\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/PushSubscriptionKeys", .kind = .dictionary, .native_kind = .dictionary, .idl = "PushSubscriptionKeys", .name = "PushSubscriptionKeys", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 56, .structural_status = .integrated }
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
