// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/SubmitEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "SubmitEvent";
pub const definition_id = "webref/interface/SubmitEvent";
pub const owner = "src/core/webapi/modules/event/SubmitEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "SubmitEvent/attribute/submitter/64e6df846ab0d3164a35385b", .name = "submitter", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"submitter\",\"static\":false,\"special\":[],\"type\":\"HTMLElement?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/HTMLElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLElement", .name = "HTMLElement", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "SubmitEvent/constructor/constructor/09406cd4e660a627cce722ba", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"SubmitEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/SubmitEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "SubmitEventInit", .name = "SubmitEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
};
