// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/XRSessionEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "XRSessionEvent";
pub const definition_id = "webref/interface/XRSessionEvent";
pub const owner = "src/core/webapi/modules/event/data/XRSessionEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "XRSessionEvent/attribute/session/32fe383d96767606bbe65301", .name = "session", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"session\",\"static\":false,\"special\":[],\"type\":\"XRSession\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRSession", .kind = .interface, .native_kind = .reference, .idl = "XRSession", .name = "XRSession", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webxr.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "XRSessionEvent/constructor/constructor/8799e1af273371690f9a78c7", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"XRSessionEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/XRSessionEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "XRSessionEventInit", .name = "XRSessionEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/webxr.json", .source_line = 0, .structural_status = .typed },
};
