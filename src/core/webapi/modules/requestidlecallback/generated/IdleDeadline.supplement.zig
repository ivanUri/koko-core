// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/scheduling-apis/IdleDeadline.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "IdleDeadline";
pub const definition_id = "webref/interface/IdleDeadline";
pub const missing_members = &.{
    structural.Member{ .id = "IdleDeadline/attribute/didTimeout/e2b0fcb8b4a4f913a44658fe", .name = "didTimeout", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"didTimeout\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "boolean" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "requestidlecallback.idl", .source_line = 17, .structural_status = .integrated },
    structural.Member{ .id = "IdleDeadline/operation/timeRemaining/7ebb9df6be3de4cf5fa889b2", .name = "timeRemaining", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"timeRemaining\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":\"DOMHighResTimeStamp\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "DOMHighResTimeStamp" }, .return_type = .{ .kind = .unknown, .idl = "DOMHighResTimeStamp" }, .source_file = "requestidlecallback.idl", .source_line = 16, .structural_status = .integrated },
};
