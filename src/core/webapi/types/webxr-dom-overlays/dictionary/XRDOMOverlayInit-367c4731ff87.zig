// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-dom-overlays.idl:18
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRDOMOverlayInit",
    .name = "XRDOMOverlayInit",
    .kind = .dictionary,
    .specification = "DOM",
    .source_file = "webxr-dom-overlays.idl",
    .source_line = 18,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/XRDOMOverlayInit/dictionary-member/root/6b1c01f96007ae9029a6e4b8", .name = "root", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"root\",\"static\":false,\"special\":[],\"type\":\"Element\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-dom-overlays.idl", .source_line = 19, .structural_status = .integrated }},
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
