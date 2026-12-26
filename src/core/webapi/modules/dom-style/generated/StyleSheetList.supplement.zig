// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/css/StyleSheetList.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "StyleSheetList";
pub const definition_id = "webref/interface/StyleSheetList";
pub const missing_members = &.{
    structural.Member{ .id = "StyleSheetList/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "unsigned long" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "DOM-Style.idl", .source_line = 19, .structural_status = .integrated },
    structural.Member{ .id = "StyleSheetList/operation/item/44ab7807c8815a39f0f5285a", .name = "item", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"item\",\"static\":false,\"special\":[\"getter\"],\"type\":\"CSSStyleSheet?\",\"returnType\":\"CSSStyleSheet?\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "CSSStyleSheet?" }, .return_type = .{ .kind = .unknown, .idl = "CSSStyleSheet?" }, .source_file = "cssom.idl", .source_line = 53, .structural_status = .integrated },
    structural.Member{ .id = "StyleSheetList/operation/item/ff6ce79c0325fd1afeab90f5", .name = "item", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"item\",\"static\":false,\"special\":[],\"type\":\"StyleSheet\",\"returnType\":\"StyleSheet\",\"arguments\":[{\"type\":\"in unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "StyleSheet" }, .return_type = .{ .kind = .unknown, .idl = "StyleSheet" }, .source_file = "DOM-Style.idl", .source_line = 20, .structural_status = .integrated },
};
