// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: resize-observer.idl:10
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ResizeObserverOptions",
    .name = "ResizeObserverOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "resize-observer.idl",
    .source_line = 10,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/ResizeObserverOptions/dictionary-member/box/4711cc8af3293e56e7d3283c", .name = "box", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"box\",\"static\":false,\"special\":[],\"type\":\"ResizeObserverBoxOptions\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ResizeObserverBoxOptions", .kind = .@"enum", .native_kind = .@"enum", .idl = "ResizeObserverBoxOptions", .name = "ResizeObserverBoxOptions", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"content-box\"", .source_file = "resize-observer.idl", .source_line = 11, .structural_status = .integrated }},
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
