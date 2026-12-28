// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/RTCDTMFToneChangeEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "RTCDTMFToneChangeEvent";
pub const definition_id = "webref/interface/RTCDTMFToneChangeEvent";
pub const owner = "src/core/webapi/modules/event/data/RTCDTMFToneChangeEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "RTCDTMFToneChangeEvent/attribute/tone/574e00b01e2bfadcc14f7bc4", .name = "tone", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"tone\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webrtc.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "RTCDTMFToneChangeEvent/constructor/constructor/52ac9c01ec326ab83f781485", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"RTCDTMFToneChangeEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/RTCDTMFToneChangeEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCDTMFToneChangeEventInit", .name = "RTCDTMFToneChangeEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/webrtc.json", .source_line = 0, .structural_status = .typed },
};
