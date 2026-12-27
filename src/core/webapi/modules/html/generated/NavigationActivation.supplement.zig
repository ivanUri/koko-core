// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/navigation/NavigationActivation.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "NavigationActivation";
pub const definition_id = "webref/interface/NavigationActivation";
pub const owner = "src/core/webapi/modules/navigation/NavigationActivation.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "NavigationActivation/attribute/entry/cb6cd6337ff31158ebadaddc", .name = "entry", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"entry\",\"static\":false,\"special\":[],\"type\":\"NavigationHistoryEntry\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/NavigationHistoryEntry", .kind = .interface, .native_kind = .reference, .idl = "NavigationHistoryEntry", .name = "NavigationHistoryEntry", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "NavigationActivation/attribute/from/c84cb3c7b754287446483662", .name = "from", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"from\",\"static\":false,\"special\":[],\"type\":\"NavigationHistoryEntry?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/NavigationHistoryEntry", .kind = .interface, .native_kind = .reference, .idl = "NavigationHistoryEntry", .name = "NavigationHistoryEntry", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "NavigationActivation/attribute/navigationType/1a906b553255da1e94d90870", .name = "navigationType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"navigationType\",\"static\":false,\"special\":[],\"type\":\"NavigationType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/NavigationType", .kind = .@"enum", .native_kind = .@"enum", .idl = "NavigationType", .name = "NavigationType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
};
