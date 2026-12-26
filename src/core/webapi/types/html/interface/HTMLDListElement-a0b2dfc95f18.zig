// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:339
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HTMLDListElement",
    .name = "HTMLDListElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 339,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "HTMLElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "HTMLDListElement/attribute/compact/7758cdd03995dfc2a77249fe", .name = "compact", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"compact\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 3015, .structural_status = .integrated },
        structural.Member{ .id = "HTMLDListElement/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 340, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/element/html/DList.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
