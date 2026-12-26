// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/CloseEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "CloseEvent";
pub const definition_id = "webref/interface/CloseEvent";
pub const missing_members = &.{
    structural.Member{ .id = "CloseEvent/attribute/code/df43a45b85367a1117c5b44b", .name = "code", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"code\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "unsigned short" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "websockets.idl", .source_line = 40, .structural_status = .integrated },
    structural.Member{ .id = "CloseEvent/attribute/reason/89242c4d17e46cd427f27e4f", .name = "reason", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"reason\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "USVString" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "websockets.idl", .source_line = 41, .structural_status = .integrated },
    structural.Member{ .id = "CloseEvent/attribute/wasClean/cf657fd38dfdac99f7c040b5", .name = "wasClean", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"wasClean\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "boolean" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "websockets.idl", .source_line = 39, .structural_status = .integrated },
    structural.Member{ .id = "CloseEvent/constructor/constructor/be5f68a79dce85a2755c10c9", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CloseEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "websockets.idl", .source_line = 37, .structural_status = .integrated },
};
