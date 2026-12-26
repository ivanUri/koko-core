// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1830
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/PopoverTargetAttributes",
    .name = "PopoverTargetAttributes",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1830,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "interface-mixin/PopoverTargetAttributes/attribute/popoverTargetAction/bd606c9f1536714926b40f41", .name = "popoverTargetAction", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"popoverTargetAction\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1832, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/PopoverTargetAttributes/attribute/popoverTargetElement/4207b1f6c721a4c8500270bc", .name = "popoverTargetElement", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"popoverTargetElement\",\"static\":false,\"special\":[],\"type\":\"Element?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1831, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface_mixin,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
