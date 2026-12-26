// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:505
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/StaticRange",
    .name = "StaticRange",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 505,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "NodeRange",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "StaticRange/constructor/constructor/8ab7c57fc2a9a74f4e006a86", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"StaticRangeInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "init", .type = .{ .id = "webref/dictionary/StaticRangeInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "StaticRangeInit", .name = "StaticRangeInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "dom.idl", .source_line = 506, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/dom/StaticRange.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
