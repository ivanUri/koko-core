// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/workers/shared_worker.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "SharedWorker";
pub const definition_id = "webref/interface/SharedWorker";
pub const missing_members = &.{
    structural.Member{ .id = "SharedWorker/attribute/onerror/63aa3ccd4ea524bd5609c68e", .name = "onerror", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"onerror\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "EventHandler" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "html.idl", .source_line = 2807, .structural_status = .integrated },
    structural.Member{ .id = "SharedWorker/attribute/port/45fd9a075ffc5ff640708d0a", .name = "port", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"port\",\"static\":false,\"special\":[],\"type\":\"MessagePort\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "MessagePort" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "html.idl", .source_line = 2835, .structural_status = .integrated },
    structural.Member{ .id = "SharedWorker/constructor/constructor/30811c3687d6090937d470b5", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"(TrustedScriptURL or USVString)\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"(DOMString or SharedWorkerOptions)\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "html.idl", .source_line = 2833, .structural_status = .integrated },
};
