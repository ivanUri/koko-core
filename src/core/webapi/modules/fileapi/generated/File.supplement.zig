// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/fileapi/File.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "File";
pub const definition_id = "webref/interface/File";
pub const missing_members = &.{
    structural.Member{ .id = "File/attribute/lastModified/3060272f3529acbd2346066c", .name = "lastModified", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"lastModified\",\"static\":false,\"special\":[],\"type\":\"long long\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "long long" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "FileAPI.idl", .source_line = 42, .structural_status = .integrated },
    structural.Member{ .id = "File/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "DOMString" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "FileAPI.idl", .source_line = 41, .structural_status = .integrated },
    structural.Member{ .id = "File/attribute/webkitRelativePath/e165536fb685c57a00fd4543", .name = "webkitRelativePath", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"webkitRelativePath\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "USVString" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "entries-api.idl", .source_line = 7, .structural_status = .integrated },
    structural.Member{ .id = "File/constructor/constructor/5cdf105d22a34e33eec1cf8e", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"sequence<BlobPart>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"FilePropertyBag\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "FileAPI.idl", .source_line = 38, .structural_status = .integrated },
};
