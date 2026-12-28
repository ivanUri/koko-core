// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/css/StyleSheetList.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "StyleSheetList";
pub const definition_id = "webref/interface/StyleSheetList";
pub const owner = "src/core/webapi/modules/css/StyleSheetList.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "StyleSheetList/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/cssom-1.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "StyleSheetList/special-operation/item/cce6e9bef513a5219e0fa431", .name = "item", .kind = .special_operation, .signature = "{\"kind\":\"special-operation\",\"name\":\"item\",\"static\":false,\"special\":[\"getter\"],\"type\":\"CSSStyleSheet?\",\"returnType\":\"CSSStyleSheet?\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSStyleSheet", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleSheet", .name = "CSSStyleSheet", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/cssom-1.json", .source_line = 0, .structural_status = .typed },
};
