// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/element/html/Media.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "TimeRanges";
pub const definition_id = "webref/interface/TimeRanges";
pub const missing_members = &.{
    structural.Member{ .id = "TimeRanges/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "unsigned long" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "html.idl", .source_line = 740, .structural_status = .integrated },
    structural.Member{ .id = "TimeRanges/operation/end/7f0e7be1df1a36ae95e6c181", .name = "end", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"end\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":\"double\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "double" }, .return_type = .{ .kind = .unknown, .idl = "double" }, .source_file = "html.idl", .source_line = 742, .structural_status = .integrated },
    structural.Member{ .id = "TimeRanges/operation/start/2ce7ecadd46a139d135f2e3d", .name = "start", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"start\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":\"double\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "double" }, .return_type = .{ .kind = .unknown, .idl = "double" }, .source_file = "html.idl", .source_line = 741, .structural_status = .integrated },
};
