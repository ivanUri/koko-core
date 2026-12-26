// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/css/CSSGroupingRule.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "CSSGroupingRule";
pub const definition_id = "webref/interface/CSSGroupingRule";
pub const missing_members = &.{
    structural.Member{ .id = "CSSGroupingRule/attribute/cssRules/f7a722bf5b8fa3cd5172aec7", .name = "cssRules", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"cssRules\",\"static\":false,\"special\":[],\"type\":\"CSSRuleList\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "CSSRuleList" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "cssom.idl", .source_line = 108, .structural_status = .integrated },
    structural.Member{ .id = "CSSGroupingRule/operation/deleteRule/dcf7795408a4ed68e3309435", .name = "deleteRule", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"deleteRule\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "undefined" }, .return_type = .{ .kind = .unknown, .idl = "undefined" }, .source_file = "cssom.idl", .source_line = 110, .structural_status = .integrated },
    structural.Member{ .id = "CSSGroupingRule/operation/insertRule/f3cf552e25023569d7489d21", .name = "insertRule", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"insertRule\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":\"unsigned long\",\"arguments\":[{\"type\":\"CSSOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"unsigned long\",\"optional\":true,\"variadic\":false,\"default\":\"0\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "unsigned long" }, .return_type = .{ .kind = .unknown, .idl = "unsigned long" }, .source_file = "cssom.idl", .source_line = 109, .structural_status = .integrated },
};
