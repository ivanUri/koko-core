// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/dom/DOMParser.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "DOMParser";
pub const definition_id = "webref/interface/DOMParser";
pub const owner = "src/core/webapi/modules/dom/DOMParser.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "DOMParser/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "DOMParser/operation/parseFromString/5738c47f6a7498d121fed1b6", .name = "parseFromString", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"parseFromString\",\"static\":false,\"special\":[],\"type\":\"Document\",\"returnType\":\"Document\",\"arguments\":[{\"type\":\"(TrustedHTML or DOMString)\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"DOMParserSupportedType\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Document", .kind = .interface, .native_kind = .reference, .idl = "Document", .name = "Document", .nullable = false }, .return_type = .{ .id = "webref/interface/Document", .kind = .interface, .native_kind = .reference, .idl = "Document", .name = "Document", .nullable = false }, .arguments = &.{ .{ .name = "string", .type = .{ .id = "union/2240bcd78f2d5536b12af324", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/TrustedHTML", .kind = .interface, .native_kind = .reference, .idl = "TrustedHTML", .name = "TrustedHTML", .nullable = false }, .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "type", .type = .{ .id = "webref/enum/DOMParserSupportedType", .kind = .@"enum", .native_kind = .@"enum", .idl = "DOMParserSupportedType", .name = "DOMParserSupportedType", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
};
