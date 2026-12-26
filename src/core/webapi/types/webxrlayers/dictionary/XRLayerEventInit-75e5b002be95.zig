// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxrlayers.idl:255
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRLayerEventInit",
    .name = "XRLayerEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxrlayers.idl",
    .source_line = 255,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/XRLayerEventInit/dictionary-member/layer/8e9ce98ca8d74c2abe4a6e1f", .name = "layer", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"layer\",\"static\":false,\"special\":[],\"type\":\"XRLayer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/XRLayer", .kind = .interface, .native_kind = .reference, .idl = "XRLayer", .name = "XRLayer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 256, .structural_status = .integrated }},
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
