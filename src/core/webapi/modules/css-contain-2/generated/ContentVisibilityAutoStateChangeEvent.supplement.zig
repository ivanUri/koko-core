// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/ContentVisibilityAutoStateChangeEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "ContentVisibilityAutoStateChangeEvent";
pub const definition_id = "webref/interface/ContentVisibilityAutoStateChangeEvent";
pub const owner = "src/core/webapi/modules/event/data/ContentVisibilityAutoStateChangeEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "ContentVisibilityAutoStateChangeEvent/attribute/skipped/e223fe3c1d92383d6e395bc5", .name = "skipped", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"skipped\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/css-contain-2.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "ContentVisibilityAutoStateChangeEvent/constructor/constructor/81005110e7cb0c41defdcfef", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"ContentVisibilityAutoStateChangeEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/ContentVisibilityAutoStateChangeEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "ContentVisibilityAutoStateChangeEventInit", .name = "ContentVisibilityAutoStateChangeEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/css-contain-2.json", .source_line = 0, .structural_status = .typed },
};
