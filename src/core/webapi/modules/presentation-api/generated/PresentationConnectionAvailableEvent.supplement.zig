// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/PresentationConnectionAvailableEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "PresentationConnectionAvailableEvent";
pub const definition_id = "webref/interface/PresentationConnectionAvailableEvent";
pub const owner = "src/core/webapi/modules/event/data/PresentationConnectionAvailableEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "PresentationConnectionAvailableEvent/attribute/connection/4f0f00bcf08452bc358315bb", .name = "connection", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"connection\",\"static\":false,\"special\":[],\"type\":\"PresentationConnection\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PresentationConnection", .kind = .interface, .native_kind = .reference, .idl = "PresentationConnection", .name = "PresentationConnection", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/presentation-api.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "PresentationConnectionAvailableEvent/constructor/constructor/cc2a7124502af3e8dfd6523f", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PresentationConnectionAvailableEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/PresentationConnectionAvailableEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PresentationConnectionAvailableEventInit", .name = "PresentationConnectionAvailableEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/presentation-api.json", .source_line = 0, .structural_status = .typed },
};
