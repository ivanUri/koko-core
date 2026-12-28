// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/PageRevealEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "PageRevealEvent";
pub const definition_id = "webref/interface/PageRevealEvent";
pub const owner = "src/core/webapi/modules/event/data/PageRevealEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "PageRevealEvent/attribute/viewTransition/00383a9bce19c61790df4805", .name = "viewTransition", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"viewTransition\",\"static\":false,\"special\":[],\"type\":\"ViewTransition?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/ViewTransition", .kind = .interface, .native_kind = .reference, .idl = "ViewTransition", .name = "ViewTransition", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "PageRevealEvent/constructor/constructor/eda4ecf7ebf5393bb6a69593", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PageRevealEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/PageRevealEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PageRevealEventInit", .name = "PageRevealEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
};
