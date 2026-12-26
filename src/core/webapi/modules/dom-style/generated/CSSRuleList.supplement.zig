// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/css/CSSRuleList.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "CSSRuleList";
pub const definition_id = "webref/interface/CSSRuleList";
pub const missing_members = &.{
    structural.Member{ .id = "CSSRuleList/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "unsigned long" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "DOM-Style.idl", .source_line = 59, .structural_status = .integrated },
    structural.Member{ .id = "CSSRuleList/operation/item/44ab7807c8815a39f0f5285a", .name = "item", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"item\",\"static\":false,\"special\":[\"getter\"],\"type\":\"CSSRule?\",\"returnType\":\"CSSRule?\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "CSSRule?" }, .return_type = .{ .kind = .unknown, .idl = "CSSRule?" }, .source_file = "cssom.idl", .source_line = 69, .structural_status = .integrated },
    structural.Member{ .id = "CSSRuleList/operation/item/ff6ce79c0325fd1afeab90f5", .name = "item", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"item\",\"static\":false,\"special\":[],\"type\":\"CSSRule\",\"returnType\":\"CSSRule\",\"arguments\":[{\"type\":\"in unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "CSSRule" }, .return_type = .{ .kind = .unknown, .idl = "CSSRule" }, .source_file = "DOM-Style.idl", .source_line = 60, .structural_status = .integrated },
};
