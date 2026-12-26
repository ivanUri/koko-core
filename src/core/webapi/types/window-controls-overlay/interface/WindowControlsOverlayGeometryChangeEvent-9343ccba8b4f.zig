// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: window-controls-overlay.idl:19
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WindowControlsOverlayGeometryChangeEvent",
    .name = "WindowControlsOverlayGeometryChangeEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "window-controls-overlay.idl",
    .source_line = 19,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WindowControlsOverlayGeometryChangeEvent/attribute/titlebarAreaRect/c8ceacd13e6e4b4a9411288d", .name = "titlebarAreaRect", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"titlebarAreaRect\",\"static\":false,\"special\":[],\"type\":\"DOMRect\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMRect", .kind = .interface, .native_kind = .reference, .idl = "DOMRect", .name = "DOMRect", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-controls-overlay.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "WindowControlsOverlayGeometryChangeEvent/attribute/visible/d3ba5591ddddc0eee4680488", .name = "visible", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"visible\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "window-controls-overlay.idl", .source_line = 22, .structural_status = .integrated },
        structural.Member{ .id = "WindowControlsOverlayGeometryChangeEvent/constructor/constructor/2fc2d2cdb58bd543d2f8fc9d", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"WindowControlsOverlayGeometryChangeEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/WindowControlsOverlayGeometryChangeEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "WindowControlsOverlayGeometryChangeEventInit", .name = "WindowControlsOverlayGeometryChangeEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "window-controls-overlay.idl", .source_line = 20, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
