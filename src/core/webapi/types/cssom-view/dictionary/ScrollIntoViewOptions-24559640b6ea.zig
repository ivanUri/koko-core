// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cssom-view.idl:107
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ScrollIntoViewOptions",
    .name = "ScrollIntoViewOptions",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "cssom-view.idl",
    .source_line = 107,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "ScrollOptions",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/ScrollIntoViewOptions/dictionary-member/block/780fb41b91a707b8b12cb3fe", .name = "block", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"block\",\"static\":false,\"special\":[],\"type\":\"ScrollLogicalPosition\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ScrollLogicalPosition", .kind = .@"enum", .native_kind = .@"enum", .idl = "ScrollLogicalPosition", .name = "ScrollLogicalPosition", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"start\"", .source_file = "cssom-view.idl", .source_line = 108, .structural_status = .integrated }, structural.Member{ .id = "dictionary/ScrollIntoViewOptions/dictionary-member/container/1f732bbde0d28dba47b2ea47", .name = "container", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"container\",\"static\":false,\"special\":[],\"type\":\"ScrollIntoViewContainer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ScrollIntoViewContainer", .kind = .@"enum", .native_kind = .@"enum", .idl = "ScrollIntoViewContainer", .name = "ScrollIntoViewContainer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"all\"", .source_file = "cssom-view.idl", .source_line = 110, .structural_status = .integrated }, structural.Member{ .id = "dictionary/ScrollIntoViewOptions/dictionary-member/inline/1f396d4322c93c76f151afff", .name = "inline", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"inline\",\"static\":false,\"special\":[],\"type\":\"ScrollLogicalPosition\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ScrollLogicalPosition", .kind = .@"enum", .native_kind = .@"enum", .idl = "ScrollLogicalPosition", .name = "ScrollLogicalPosition", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"nearest\"", .source_file = "cssom-view.idl", .source_line = 109, .structural_status = .integrated } },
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
