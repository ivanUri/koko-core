// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/CookieChangeEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "CookieChangeEvent";
pub const definition_id = "webref/interface/CookieChangeEvent";
pub const missing_members = &.{
    structural.Member{ .id = "CookieChangeEvent/attribute/changed/a9944a615b5e0877a3300e48", .name = "changed", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"changed\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<CookieListItem>\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "FrozenArray<CookieListItem>" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "cookiestore.idl", .source_line = 78, .structural_status = .integrated },
    structural.Member{ .id = "CookieChangeEvent/attribute/deleted/c033f03f2822cf6bfb522931", .name = "deleted", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"deleted\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<CookieListItem>\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "FrozenArray<CookieListItem>" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "cookiestore.idl", .source_line = 79, .structural_status = .integrated },
    structural.Member{ .id = "CookieChangeEvent/constructor/constructor/1ea70200174e66cb02c979e9", .name = "constructor", .kind = .unknown, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CookieChangeEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "cookiestore.idl", .source_line = 77, .structural_status = .integrated },
};
