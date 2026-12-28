// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/PageSwapEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "PageSwapEvent";
pub const definition_id = "webref/interface/PageSwapEvent";
pub const owner = "src/core/webapi/modules/event/data/PageSwapEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "PageSwapEvent/attribute/activation/f88e39754e40bc663010622b", .name = "activation", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"activation\",\"static\":false,\"special\":[],\"type\":\"NavigationActivation?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/NavigationActivation", .kind = .interface, .native_kind = .reference, .idl = "NavigationActivation", .name = "NavigationActivation", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "PageSwapEvent/attribute/viewTransition/00383a9bce19c61790df4805", .name = "viewTransition", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"viewTransition\",\"static\":false,\"special\":[],\"type\":\"ViewTransition?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/ViewTransition", .kind = .interface, .native_kind = .reference, .idl = "ViewTransition", .name = "ViewTransition", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "PageSwapEvent/constructor/constructor/46c258775dcf9310340465d3", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PageSwapEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/PageSwapEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PageSwapEventInit", .name = "PageSwapEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
};
