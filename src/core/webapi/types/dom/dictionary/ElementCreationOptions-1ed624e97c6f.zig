// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:315
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ElementCreationOptions",
    .name = "ElementCreationOptions",
    .kind = .dictionary,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 315,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ElementCreationOptions/dictionary-member/customElementRegistry/6d72741d8cb2b544c69a80c6", .name = "customElementRegistry", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"customElementRegistry\",\"static\":false,\"special\":[],\"type\":\"CustomElementRegistry?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CustomElementRegistry", .kind = .interface, .native_kind = .reference, .idl = "CustomElementRegistry", .name = "CustomElementRegistry", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 316, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ElementCreationOptions/dictionary-member/is/d3fe615d369efaf875d2a82d", .name = "is", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"is\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 317, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
