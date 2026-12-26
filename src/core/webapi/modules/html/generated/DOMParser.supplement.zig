// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/dom/DOMParser.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "DOMParser";
pub const definition_id = "webref/interface/DOMParser";
pub const missing_members = &.{
    structural.Member{ .id = "DOMParser/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "html.idl", .source_line = 2451, .structural_status = .integrated },
    structural.Member{ .id = "DOMParser/operation/parseFromString/5738c47f6a7498d121fed1b6", .name = "parseFromString", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"parseFromString\",\"static\":false,\"special\":[],\"type\":\"Document\",\"returnType\":\"Document\",\"arguments\":[{\"type\":\"(TrustedHTML or DOMString)\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"DOMParserSupportedType\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Document" }, .return_type = .{ .kind = .unknown, .idl = "Document" }, .source_file = "html.idl", .source_line = 2453, .structural_status = .integrated },
};
