// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/XRInputSourceEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "XRInputSourceEvent";
pub const definition_id = "webref/interface/XRInputSourceEvent";
pub const owner = "src/core/webapi/modules/event/data/XRInputSourceEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "XRInputSourceEvent/attribute/frame/034359208f40f150669019de", .name = "frame", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"frame\",\"static\":false,\"special\":[],\"type\":\"XRFrame\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRFrame", .kind = .interface, .native_kind = .reference, .idl = "XRFrame", .name = "XRFrame", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webxr.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "XRInputSourceEvent/attribute/inputSource/5bb530291d7b5f9ad890a086", .name = "inputSource", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"inputSource\",\"static\":false,\"special\":[],\"type\":\"XRInputSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRInputSource", .kind = .interface, .native_kind = .reference, .idl = "XRInputSource", .name = "XRInputSource", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webxr.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "XRInputSourceEvent/constructor/constructor/96335c3e2f8f44b0325241be", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"XRInputSourceEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/XRInputSourceEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "XRInputSourceEventInit", .name = "XRInputSourceEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/webxr.json", .source_line = 0, .structural_status = .typed },
};
