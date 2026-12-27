// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/cdata/Comment.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "Comment";
pub const definition_id = "webref/interface/Comment";
pub const owner = "src/core/webapi/modules/cdata/Comment.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "Comment/constructor/constructor/f2cedf1d8a6b2785fc5e2f0b", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":true,\"variadic\":false,\"default\":\"\\\"\\\"\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "data", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = true, .variadic = false, .default_value = "\"\"", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/dom.json", .source_line = 0, .structural_status = .typed },
};
