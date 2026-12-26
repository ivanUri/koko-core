// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: captured-mouse-events.idl:13
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CapturedMouseEventInit",
    .name = "CapturedMouseEventInit",
    .kind = .dictionary,
    .specification = "EVENTS",
    .source_file = "captured-mouse-events.idl",
    .source_line = 13,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/CapturedMouseEventInit/dictionary-member/surfaceX/4d1cfa7066ac0ef3d5dd5f9e", .name = "surfaceX", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"surfaceX\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "-1", .source_file = "captured-mouse-events.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CapturedMouseEventInit/dictionary-member/surfaceY/bfdf539e661e8c9453f15afa", .name = "surfaceY", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"surfaceY\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "-1", .source_file = "captured-mouse-events.idl", .source_line = 15, .structural_status = .integrated }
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
