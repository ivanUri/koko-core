// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/XRLayerEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "XRLayerEvent";
pub const definition_id = "webref/interface/XRLayerEvent";
pub const owner = "src/core/webapi/modules/event/data/XRLayerEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "XRLayerEvent/attribute/layer/aa656731295ad4ab4cb92196", .name = "layer", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"layer\",\"static\":false,\"special\":[],\"type\":\"XRLayer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRLayer", .kind = .interface, .native_kind = .reference, .idl = "XRLayer", .name = "XRLayer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webxrlayers-1.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "XRLayerEvent/constructor/constructor/e1ccb0f94cc9899d87a6cf4f", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"XRLayerEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/XRLayerEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "XRLayerEventInit", .name = "XRLayerEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/webxrlayers-1.json", .source_line = 0, .structural_status = .typed },
};
