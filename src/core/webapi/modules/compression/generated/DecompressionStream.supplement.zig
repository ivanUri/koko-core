// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/streams/DecompressionStream.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "DecompressionStream";
pub const definition_id = "webref/interface/DecompressionStream";
pub const missing_members = &.{
    structural.Member{ .id = "DecompressionStream/attribute/readable/54969fa8e6f1ce896536efe6", .name = "readable", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"readable\",\"static\":false,\"special\":[],\"type\":\"ReadableStream\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "ReadableStream" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "streams.idl", .source_line = 228, .structural_status = .integrated },
    structural.Member{ .id = "DecompressionStream/attribute/writable/4f9a455f8dc227a3ca399d7e", .name = "writable", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"writable\",\"static\":false,\"special\":[],\"type\":\"WritableStream\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "WritableStream" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "streams.idl", .source_line = 229, .structural_status = .integrated },
    structural.Member{ .id = "DecompressionStream/constructor/constructor/946abd4ba89d1ff61cdb13e7", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"CompressionFormat\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "compression.idl", .source_line = 21, .structural_status = .integrated },
};
