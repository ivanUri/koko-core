// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/BlobEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "BlobEvent";
pub const definition_id = "webref/interface/BlobEvent";
pub const owner = "src/core/webapi/modules/event/data/BlobEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "BlobEvent/attribute/data/93602bbe7988577ec200893a", .name = "data", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"Blob\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Blob", .kind = .interface, .native_kind = .reference, .idl = "Blob", .name = "Blob", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/mediastream-recording.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "BlobEvent/attribute/timecode/ee79c1d2138c63fd03d3ccad", .name = "timecode", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"timecode\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/mediastream-recording.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "BlobEvent/constructor/constructor/d5e54546aa1199062e1dae67", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"BlobEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/BlobEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "BlobEventInit", .name = "BlobEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/mediastream-recording.json", .source_line = 0, .structural_status = .typed },
};
