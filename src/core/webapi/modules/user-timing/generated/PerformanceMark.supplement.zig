// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/performance-timeline/Performance.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "PerformanceMark";
pub const definition_id = "webref/interface/PerformanceMark";
pub const owner = "src/core/webapi/modules/performance-timeline/Performance.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "PerformanceMark/attribute/detail/34009eb3c2ccaa7a5f211028", .name = "detail", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"detail\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/user-timing.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "PerformanceMark/constructor/constructor/9ca0560a9b3fbe54ea085249", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PerformanceMarkOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "markName", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "markOptions", .type = .{ .id = "webref/dictionary/PerformanceMarkOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "PerformanceMarkOptions", .name = "PerformanceMarkOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/user-timing.json", .source_line = 0, .structural_status = .typed },
};
