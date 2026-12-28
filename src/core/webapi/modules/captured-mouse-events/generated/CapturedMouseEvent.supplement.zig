// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/CapturedMouseEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "CapturedMouseEvent";
pub const definition_id = "webref/interface/CapturedMouseEvent";
pub const owner = "src/core/webapi/modules/event/data/CapturedMouseEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "CapturedMouseEvent/attribute/surfaceX/cd8ae0861391b0e1be579976", .name = "surfaceX", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"surfaceX\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/captured-mouse-events.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "CapturedMouseEvent/attribute/surfaceY/9288789288bf6b77a830d5a3", .name = "surfaceY", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"surfaceY\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/captured-mouse-events.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "CapturedMouseEvent/constructor/constructor/f6b62eecf291eebecfcd8613", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CapturedMouseEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/CapturedMouseEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "CapturedMouseEventInit", .name = "CapturedMouseEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/captured-mouse-events.json", .source_line = 0, .structural_status = .typed },
};
