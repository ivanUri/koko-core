// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/streams/TransformStream.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "TransformStream";
pub const definition_id = "webref/interface/TransformStream";
pub const missing_members = &.{
    structural.Member{ .id = "TransformStream/attribute/readable/54969fa8e6f1ce896536efe6", .name = "readable", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"readable\",\"static\":false,\"special\":[],\"type\":\"ReadableStream\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "ReadableStream" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "streams.idl", .source_line = 173, .structural_status = .integrated },
    structural.Member{ .id = "TransformStream/attribute/writable/4f9a455f8dc227a3ca399d7e", .name = "writable", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"writable\",\"static\":false,\"special\":[],\"type\":\"WritableStream\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "WritableStream" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "streams.idl", .source_line = 174, .structural_status = .integrated },
    structural.Member{ .id = "TransformStream/constructor/constructor/77bb9f89c41b49b83d79c4c4", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"object\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"QueuingStrategy\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]},{\"type\":\"QueuingStrategy\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "streams.idl", .source_line = 169, .structural_status = .integrated },
};
