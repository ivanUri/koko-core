// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxrlayers.idl:250
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRLayerEvent",
    .name = "XRLayerEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxrlayers.idl",
    .source_line = 250,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRLayerEvent/attribute/layer/aa656731295ad4ab4cb92196", .name = "layer", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"layer\",\"static\":false,\"special\":[],\"type\":\"XRLayer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRLayer", .kind = .interface, .native_kind = .reference, .idl = "XRLayer", .name = "XRLayer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 252, .structural_status = .integrated },
        structural.Member{ .id = "XRLayerEvent/constructor/constructor/e1ccb0f94cc9899d87a6cf4f", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"XRLayerEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/XRLayerEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "XRLayerEventInit", .name = "XRLayerEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 251, .structural_status = .integrated }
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
