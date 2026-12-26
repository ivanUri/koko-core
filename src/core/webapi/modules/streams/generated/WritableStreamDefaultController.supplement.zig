// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/streams/WritableStreamDefaultController.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "WritableStreamDefaultController";
pub const definition_id = "webref/interface/WritableStreamDefaultController";
pub const missing_members = &.{
    structural.Member{ .id = "WritableStreamDefaultController/attribute/signal/3395010637651a255f7b6178", .name = "signal", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"signal\",\"static\":false,\"special\":[],\"type\":\"AbortSignal\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "AbortSignal" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "streams.idl", .source_line = 163, .structural_status = .integrated },
    structural.Member{ .id = "WritableStreamDefaultController/operation/error/e7ec6fe8dae1686ae118125d", .name = "error", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"error\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"any\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "undefined" }, .return_type = .{ .kind = .unknown, .idl = "undefined" }, .source_file = "streams.idl", .source_line = 164, .structural_status = .integrated },
};
