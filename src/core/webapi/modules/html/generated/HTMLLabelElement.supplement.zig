// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/element/html/Label.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "HTMLLabelElement";
pub const definition_id = "webref/interface/HTMLLabelElement";
pub const owner = "src/core/webapi/modules/element/html/Label.zig";
pub const missing_members = &.{
    structural.Member{ .id = "HTMLLabelElement/attribute/form/8ea9e76a6b8f37834a226a9e", .name = "form", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"form\",\"static\":false,\"special\":[],\"type\":\"HTMLFormElement?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/HTMLFormElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLFormElement", .name = "HTMLFormElement", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "HTMLLabelElement/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
};

pub const unverified_members = &.{
    structural.Member{ .id = "HTMLLabelElement/attribute/control/fde1bebd318fdabd5c87ce8f", .name = "control", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"control\",\"static\":false,\"special\":[],\"type\":\"HTMLElement?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/HTMLElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLElement", .name = "HTMLElement", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "HTMLLabelElement/attribute/htmlFor/e05db04266036d484703c640", .name = "htmlFor", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"htmlFor\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
};
