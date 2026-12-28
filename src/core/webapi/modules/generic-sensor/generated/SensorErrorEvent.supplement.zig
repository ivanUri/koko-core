// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/SensorErrorEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "SensorErrorEvent";
pub const definition_id = "webref/interface/SensorErrorEvent";
pub const owner = "src/core/webapi/modules/event/data/SensorErrorEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "SensorErrorEvent/attribute/error/6981e73d8dbc424f29ce80fc", .name = "error", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"error\",\"static\":false,\"special\":[],\"type\":\"DOMException\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMException", .kind = .interface, .native_kind = .reference, .idl = "DOMException", .name = "DOMException", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/generic-sensor.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "SensorErrorEvent/constructor/constructor/99944171882ccca92f6da330", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"SensorErrorEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "errorEventInitDict", .type = .{ .id = "webref/dictionary/SensorErrorEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "SensorErrorEventInit", .name = "SensorErrorEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/generic-sensor.json", .source_line = 0, .structural_status = .typed },
};
