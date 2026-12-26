// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cssom-view.idl:8
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ScrollOptions",
    .name = "ScrollOptions",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "cssom-view.idl",
    .source_line = 8,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/ScrollOptions/dictionary-member/behavior/d867f7a743fbaefbd716ae83", .name = "behavior", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"behavior\",\"static\":false,\"special\":[],\"type\":\"ScrollBehavior\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .enum, .native_kind = .enum, .idl = "ScrollBehavior", .name = "ScrollBehavior", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"auto\"", .source_file = "cssom-view.idl", .source_line = 9, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
