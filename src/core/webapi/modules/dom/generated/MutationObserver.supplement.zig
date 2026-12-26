// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/base/MutationObserver.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "MutationObserver";
pub const definition_id = "webref/interface/MutationObserver";
pub const missing_members = &.{
    structural.Member{ .id = "MutationObserver/constructor/constructor/0c9e39b1f1604b8886dfad1d", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"MutationCallback\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "dom.idl", .source_line = 176, .structural_status = .integrated },
    structural.Member{ .id = "MutationObserver/operation/disconnect/66d641eaabf15f9efb01e79f", .name = "disconnect", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"disconnect\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "undefined" }, .return_type = .{ .kind = .unknown, .idl = "undefined" }, .source_file = "dom.idl", .source_line = 179, .structural_status = .integrated },
    structural.Member{ .id = "MutationObserver/operation/observe/415b7a394998c174bc86256f", .name = "observe", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"observe\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"Node\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"MutationObserverInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "undefined" }, .return_type = .{ .kind = .unknown, .idl = "undefined" }, .source_file = "dom.idl", .source_line = 178, .structural_status = .integrated },
    structural.Member{ .id = "MutationObserver/operation/takeRecords/ddf2608c1c5571ca569049aa", .name = "takeRecords", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"takeRecords\",\"static\":false,\"special\":[],\"type\":\"sequence<MutationRecord>\",\"returnType\":\"sequence<MutationRecord>\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "sequence<MutationRecord>" }, .return_type = .{ .kind = .unknown, .idl = "sequence<MutationRecord>" }, .source_file = "dom.idl", .source_line = 180, .structural_status = .integrated },
};
