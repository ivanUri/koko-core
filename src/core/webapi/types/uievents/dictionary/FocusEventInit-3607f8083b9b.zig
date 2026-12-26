// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: uievents.idl:24
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/FocusEventInit",
    .name = "FocusEventInit",
    .kind = .dictionary,
    .specification = "EVENTS",
    .source_file = "uievents.idl",
    .source_line = 24,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "UIEventInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/FocusEventInit/dictionary-member/relatedTarget/8b0dcdd380c46747f1124830", .name = "relatedTarget", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"relatedTarget\",\"static\":false,\"special\":[],\"type\":\"EventTarget?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/EventTarget", .kind = .interface, .native_kind = .reference, .idl = "EventTarget", .name = "EventTarget", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "uievents.idl", .source_line = 25, .structural_status = .integrated }},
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
