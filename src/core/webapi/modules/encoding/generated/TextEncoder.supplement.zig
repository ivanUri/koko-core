// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/encoding/TextEncoder.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "TextEncoder";
pub const definition_id = "webref/interface/TextEncoder";
pub const missing_members = &.{
    structural.Member{ .id = "TextEncoder/attribute/encoding/d1e4110c52242e84a936d5ba", .name = "encoding", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"encoding\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "DOMString" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "encoding.idl", .source_line = 30, .structural_status = .integrated },
    structural.Member{ .id = "TextEncoder/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "encoding.idl", .source_line = 40, .structural_status = .integrated },
    structural.Member{ .id = "TextEncoder/operation/encode/9b3d7f642e7d75b0685616ea", .name = "encode", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"encode\",\"static\":false,\"special\":[],\"type\":\"Uint8Array\",\"returnType\":\"Uint8Array\",\"arguments\":[{\"type\":\"USVString\",\"optional\":true,\"variadic\":false,\"default\":\"\\\"\\\"\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Uint8Array" }, .return_type = .{ .kind = .unknown, .idl = "Uint8Array" }, .source_file = "encoding.idl", .source_line = 42, .structural_status = .integrated },
    structural.Member{ .id = "TextEncoder/operation/encodeInto/1a4b8630944acbf5a0e8cc7d", .name = "encodeInto", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"encodeInto\",\"static\":false,\"special\":[],\"type\":\"TextEncoderEncodeIntoResult\",\"returnType\":\"TextEncoderEncodeIntoResult\",\"arguments\":[{\"type\":\"USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"Uint8Array\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[{\"name\":\"AllowShared\"}]}]}", .type = .{ .kind = .unknown, .idl = "TextEncoderEncodeIntoResult" }, .return_type = .{ .kind = .unknown, .idl = "TextEncoderEncodeIntoResult" }, .source_file = "encoding.idl", .source_line = 43, .structural_status = .integrated },
};
