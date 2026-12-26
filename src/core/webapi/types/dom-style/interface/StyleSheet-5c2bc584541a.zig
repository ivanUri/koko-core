// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: DOM-Style.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/StyleSheet",
    .name = "StyleSheet",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "DOM-Style.idl",
    .source_line = 7,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "StyleSheet/attribute/disabled/6c1f61c918a04a56c52d9976", .name = "disabled", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"disabled\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "StyleSheet/attribute/href/5c5e538a90495ceb2e8e72a5", .name = "href", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"href\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "StyleSheet/attribute/media/5072922c0c7ecaa80cba59df", .name = "media", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"media\",\"static\":false,\"special\":[],\"type\":\"MediaList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MediaList", .kind = .interface, .native_kind = .reference, .idl = "MediaList", .name = "MediaList", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "StyleSheet/attribute/ownerNode/648ff886ecb9964642919ce2", .name = "ownerNode", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ownerNode\",\"static\":false,\"special\":[],\"type\":\"Node\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "StyleSheet/attribute/parentStyleSheet/502c736a9f8be3ebe7a076fd", .name = "parentStyleSheet", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"parentStyleSheet\",\"static\":false,\"special\":[],\"type\":\"StyleSheet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/StyleSheet", .kind = .interface, .native_kind = .reference, .idl = "StyleSheet", .name = "StyleSheet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "StyleSheet/attribute/title/ef68f0916563152b148e9020", .name = "title", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"title\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "StyleSheet/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 8, .structural_status = .integrated }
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
