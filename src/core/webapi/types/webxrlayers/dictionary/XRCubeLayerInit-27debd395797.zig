// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxrlayers.idl:185
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRCubeLayerInit",
    .name = "XRCubeLayerInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxrlayers.idl",
    .source_line = 185,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "XRLayerInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/XRCubeLayerInit/dictionary-member/orientation/acc5d3bcc97eb9d92e2ee444", .name = "orientation", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"orientation\",\"static\":false,\"special\":[],\"type\":\"DOMPointReadOnly?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMPointReadOnly", .kind = .interface, .native_kind = .reference, .idl = "DOMPointReadOnly", .name = "DOMPointReadOnly", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 186, .structural_status = .integrated }},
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
