// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/ProgressEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "ProgressEvent";
pub const definition_id = "webref/interface/ProgressEvent";
pub const missing_members = &.{
    structural.Member{ .id = "ProgressEvent/attribute/lengthComputable/66d0dc65e14f15814a049c41", .name = "lengthComputable", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"lengthComputable\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "boolean" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "xhr.idl", .source_line = 90, .structural_status = .integrated },
    structural.Member{ .id = "ProgressEvent/attribute/loaded/4144170676c5aa7f3fb9163c", .name = "loaded", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"loaded\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "double" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "xhr.idl", .source_line = 91, .structural_status = .integrated },
    structural.Member{ .id = "ProgressEvent/attribute/total/b8cc601def432b08b2e3f7f2", .name = "total", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"total\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "double" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "xhr.idl", .source_line = 92, .structural_status = .integrated },
    structural.Member{ .id = "ProgressEvent/constructor/constructor/8e5975885baf7fd12d18dd4c", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"ProgressEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "xhr.idl", .source_line = 88, .structural_status = .integrated },
};
