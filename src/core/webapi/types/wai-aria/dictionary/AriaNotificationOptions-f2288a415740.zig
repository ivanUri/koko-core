// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: wai-aria.idl:64
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AriaNotificationOptions",
    .name = "AriaNotificationOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "wai-aria.idl",
    .source_line = 64,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/AriaNotificationOptions/dictionary-member/priority/ce5356267124fe4c81e50c52", .name = "priority", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"priority\",\"static\":false,\"special\":[],\"type\":\"AriaNotifyPriority\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/AriaNotifyPriority", .kind = .@"enum", .native_kind = .@"enum", .idl = "AriaNotifyPriority", .name = "AriaNotifyPriority", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"normal\"", .source_file = "wai-aria.idl", .source_line = 65, .structural_status = .integrated }},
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
