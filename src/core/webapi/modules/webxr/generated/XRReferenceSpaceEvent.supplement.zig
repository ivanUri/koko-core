// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/XRReferenceSpaceEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "XRReferenceSpaceEvent";
pub const definition_id = "webref/interface/XRReferenceSpaceEvent";
pub const owner = "src/core/webapi/modules/event/data/XRReferenceSpaceEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "XRReferenceSpaceEvent/attribute/referenceSpace/40d6e051c0e49dd8a9b1c6eb", .name = "referenceSpace", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"referenceSpace\",\"static\":false,\"special\":[],\"type\":\"XRReferenceSpace\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRReferenceSpace", .kind = .interface, .native_kind = .reference, .idl = "XRReferenceSpace", .name = "XRReferenceSpace", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webxr.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "XRReferenceSpaceEvent/attribute/transform/05bf2a5452f392172482af63", .name = "transform", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"transform\",\"static\":false,\"special\":[],\"type\":\"XRRigidTransform?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRRigidTransform", .kind = .interface, .native_kind = .reference, .idl = "XRRigidTransform", .name = "XRRigidTransform", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webxr.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "XRReferenceSpaceEvent/constructor/constructor/edef6c42ca44d3e1e842ad4d", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"XRReferenceSpaceEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/XRReferenceSpaceEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "XRReferenceSpaceEventInit", .name = "XRReferenceSpaceEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/webxr.json", .source_line = 0, .structural_status = .typed },
};
