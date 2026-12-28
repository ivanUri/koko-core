// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/css/TypedOM.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "CSSUnitValue";
pub const definition_id = "webref/interface/CSSUnitValue";
pub const owner = "src/core/webapi/modules/css/TypedOM.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "CSSUnitValue/attribute/unit/7baf66145bcaa1334802e317", .name = "unit", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"unit\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/css-typed-om-1.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "CSSUnitValue/attribute/value/979f5a2a306dc8e8a6b00afa", .name = "value", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"value\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/css-typed-om-1.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "CSSUnitValue/constructor/constructor/e6e981aeb3afe14008e04f93", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"double\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "value", .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "unit", .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/css-typed-om-1.json", .source_line = 0, .structural_status = .typed },
};
