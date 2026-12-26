// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:480
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Comment",
    .name = "Comment",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 480,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "CharacterData",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Comment/constructor/constructor/f2cedf1d8a6b2785fc5e2f0b", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":true,\"variadic\":false,\"default\":\"\\\"\\\"\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "data", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = true, .variadic = false, .default_value = "\"\"", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "dom.idl", .source_line = 481, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/cdata/Comment.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
