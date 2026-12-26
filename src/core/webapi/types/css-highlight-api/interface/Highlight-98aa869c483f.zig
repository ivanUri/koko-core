// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-highlight-api.idl:13
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Highlight",
    .name = "Highlight",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-highlight-api.idl",
    .source_line = 13,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Highlight/attribute/priority/a1b10580600f3866b38e7543", .name = "priority", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"priority\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-highlight-api.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "Highlight/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"HighlightType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/HighlightType", .kind = .enum, .native_kind = .enum, .idl = "HighlightType", .name = "HighlightType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-highlight-api.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "Highlight/constructor/constructor/1af9025808328affd0706b3b", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"AbstractRange\",\"optional\":false,\"variadic\":true,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "initialRanges", .type = .{ .id = "webref/interface/AbstractRange", .kind = .interface, .native_kind = .reference, .idl = "AbstractRange", .name = "AbstractRange", .nullable = false }, .optional = false, .variadic = true, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-highlight-api.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "Highlight/setlike/anonymous/71edd66b8fa5c1be82c31cc0", .name = "setlike", .kind = .setlike, .signature = "{\"kind\":\"setlike\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"AbstractRange\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AbstractRange", .kind = .interface, .native_kind = .reference, .idl = "AbstractRange", .name = "AbstractRange", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-highlight-api.idl", .source_line = 15, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
