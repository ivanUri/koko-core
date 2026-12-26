// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: touch-events.idl:55
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/TouchEventInit",
    .name = "TouchEventInit",
    .kind = .dictionary,
    .specification = "EVENTS",
    .source_file = "touch-events.idl",
    .source_line = 55,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventModifierInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/TouchEventInit/dictionary-member/changedTouches/7949c439f72d2c419f2fbbd1", .name = "changedTouches", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"changedTouches\",\"static\":false,\"special\":[],\"type\":\"sequence<Touch>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/Touch", .kind = .interface, .native_kind = .reference, .idl = "Touch", .name = "Touch", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "touch-events.idl", .source_line = 58, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TouchEventInit/dictionary-member/targetTouches/8fb2d86740c7df85e761999b", .name = "targetTouches", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"targetTouches\",\"static\":false,\"special\":[],\"type\":\"sequence<Touch>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/Touch", .kind = .interface, .native_kind = .reference, .idl = "Touch", .name = "Touch", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "touch-events.idl", .source_line = 57, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TouchEventInit/dictionary-member/touches/5a4fecc93ef99ea5ba24c6e0", .name = "touches", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"touches\",\"static\":false,\"special\":[],\"type\":\"sequence<Touch>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/Touch", .kind = .interface, .native_kind = .reference, .idl = "Touch", .name = "Touch", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "touch-events.idl", .source_line = 56, .structural_status = .integrated }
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
