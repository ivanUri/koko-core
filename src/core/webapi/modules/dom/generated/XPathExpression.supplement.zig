// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/base/XPathExpression.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "XPathExpression";
pub const definition_id = "webref/interface/XPathExpression";
pub const missing_members = &.{
    structural.Member{ .id = "XPathExpression/operation/evaluate/a391dd6149fb32b1b74f5fd3", .name = "evaluate", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"evaluate\",\"static\":false,\"special\":[],\"type\":\"XPathResult\",\"returnType\":\"XPathResult\",\"arguments\":[{\"type\":\"Node\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"unsigned short\",\"optional\":true,\"variadic\":false,\"default\":\"0\",\"extendedAttributes\":[]},{\"type\":\"XPathResult?\",\"optional\":true,\"variadic\":false,\"default\":\"null\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "XPathResult" }, .return_type = .{ .kind = .unknown, .idl = "XPathResult" }, .source_file = "dom.idl", .source_line = 644, .structural_status = .integrated },
};
