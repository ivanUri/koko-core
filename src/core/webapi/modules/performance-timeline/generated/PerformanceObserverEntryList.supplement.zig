// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/performance-timeline/PerformanceObserver.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "PerformanceObserverEntryList";
pub const definition_id = "webref/interface/PerformanceObserverEntryList";
pub const missing_members = &.{
    structural.Member{ .id = "PerformanceObserverEntryList/operation/getEntries/df3b8e475b77e293cad3744b", .name = "getEntries", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"getEntries\",\"static\":false,\"special\":[],\"type\":\"PerformanceEntryList\",\"returnType\":\"PerformanceEntryList\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "PerformanceEntryList" }, .return_type = .{ .kind = .unknown, .idl = "PerformanceEntryList" }, .source_file = "performance-timeline.idl", .source_line = 48, .structural_status = .integrated },
    structural.Member{ .id = "PerformanceObserverEntryList/operation/getEntriesByName/ddb4a182956d6cd35e34773b", .name = "getEntriesByName", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"getEntriesByName\",\"static\":false,\"special\":[],\"type\":\"PerformanceEntryList\",\"returnType\":\"PerformanceEntryList\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"DOMString\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "PerformanceEntryList" }, .return_type = .{ .kind = .unknown, .idl = "PerformanceEntryList" }, .source_file = "performance-timeline.idl", .source_line = 50, .structural_status = .integrated },
    structural.Member{ .id = "PerformanceObserverEntryList/operation/getEntriesByType/779a9070a94eafe1a4971ff9", .name = "getEntriesByType", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"getEntriesByType\",\"static\":false,\"special\":[],\"type\":\"PerformanceEntryList\",\"returnType\":\"PerformanceEntryList\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "PerformanceEntryList" }, .return_type = .{ .kind = .unknown, .idl = "PerformanceEntryList" }, .source_file = "performance-timeline.idl", .source_line = 49, .structural_status = .integrated },
};
