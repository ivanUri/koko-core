// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: pointer-animations.idl:13
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PointerTimelineOptions",
    .name = "PointerTimelineOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "pointer-animations.idl",
    .source_line = 13,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/PointerTimelineOptions/dictionary-member/axis/da1367a649413de0cc6ed3f9", .name = "axis", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"axis\",\"static\":false,\"special\":[],\"type\":\"PointerAxis\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/PointerAxis", .kind = .@"enum", .native_kind = .@"enum", .idl = "PointerAxis", .name = "PointerAxis", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"block\"", .source_file = "pointer-animations.idl", .source_line = 15, .structural_status = .integrated }, structural.Member{ .id = "dictionary/PointerTimelineOptions/dictionary-member/source/67583448df47d2224cd0a48c", .name = "source", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"source\",\"static\":false,\"special\":[],\"type\":\"Element?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "pointer-animations.idl", .source_line = 14, .structural_status = .integrated } },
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
