// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/webcrypto/Crypto.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "Crypto";
pub const definition_id = "webref/interface/Crypto";
pub const missing_members = &.{
    structural.Member{ .id = "Crypto/attribute/subtle/5a7f1bdd0df5c2ebfa80f5b9", .name = "subtle", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"subtle\",\"static\":false,\"special\":[],\"type\":\"SubtleCrypto\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "SubtleCrypto" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webcrypto.idl", .source_line = 12, .structural_status = .integrated },
    structural.Member{ .id = "Crypto/operation/getRandomValues/1d35519af30612a58239b84d", .name = "getRandomValues", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"getRandomValues\",\"static\":false,\"special\":[],\"type\":\"ArrayBufferView\",\"returnType\":\"ArrayBufferView\",\"arguments\":[{\"type\":\"ArrayBufferView\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "ArrayBufferView" }, .return_type = .{ .kind = .unknown, .idl = "ArrayBufferView" }, .source_file = "webcrypto.idl", .source_line = 13, .structural_status = .integrated },
    structural.Member{ .id = "Crypto/operation/randomUUID/1c114e9e905628acb0e36973", .name = "randomUUID", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"randomUUID\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":\"DOMString\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "DOMString" }, .return_type = .{ .kind = .unknown, .idl = "DOMString" }, .source_file = "webcrypto.idl", .source_line = 14, .structural_status = .integrated },
};
