// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-scroll-snap-2.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SnapEventInit",
    .name = "SnapEventInit",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "css-scroll-snap-2.idl",
    .source_line = 6,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SnapEventInit/dictionary-member/snapTargetBlock/6889add892fbc6e3725cb567", .name = "snapTargetBlock", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"snapTargetBlock\",\"static\":false,\"special\":[],\"type\":\"Node?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-scroll-snap-2.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SnapEventInit/dictionary-member/snapTargetInline/8b0500648dbe9107b2bca85a", .name = "snapTargetInline", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"snapTargetInline\",\"static\":false,\"special\":[],\"type\":\"Node?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-scroll-snap-2.idl", .source_line = 8, .structural_status = .integrated }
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
