// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/GPUUncapturedErrorEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "GPUUncapturedErrorEvent";
pub const definition_id = "webref/interface/GPUUncapturedErrorEvent";
pub const owner = "src/core/webapi/modules/event/data/GPUUncapturedErrorEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "GPUUncapturedErrorEvent/attribute/error/6981e73d8dbc424f29ce80fc", .name = "error", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"error\",\"static\":false,\"special\":[],\"type\":\"GPUError\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/GPUError", .kind = .interface, .native_kind = .reference, .idl = "GPUError", .name = "GPUError", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webgpu.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "GPUUncapturedErrorEvent/constructor/constructor/09342b6392757e147128051d", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"GPUUncapturedErrorEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "gpuUncapturedErrorEventInitDict", .type = .{ .id = "webref/dictionary/GPUUncapturedErrorEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUUncapturedErrorEventInit", .name = "GPUUncapturedErrorEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/webgpu.json", .source_line = 0, .structural_status = .typed },
};
