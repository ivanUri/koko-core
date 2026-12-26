// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: window-controls-overlay.idl:25
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/WindowControlsOverlayGeometryChangeEventInit",
    .name = "WindowControlsOverlayGeometryChangeEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "window-controls-overlay.idl",
    .source_line = 25,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/WindowControlsOverlayGeometryChangeEventInit/dictionary-member/titlebarAreaRect/b43d21c9681f5ece442b17e2", .name = "titlebarAreaRect", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"titlebarAreaRect\",\"static\":false,\"special\":[],\"type\":\"DOMRect\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/DOMRect", .kind = .interface, .native_kind = .reference, .idl = "DOMRect", .name = "DOMRect", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-controls-overlay.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/WindowControlsOverlayGeometryChangeEventInit/dictionary-member/visible/7d57dd8121101de265b8b24c", .name = "visible", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"visible\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "window-controls-overlay.idl", .source_line = 27, .structural_status = .integrated }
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
