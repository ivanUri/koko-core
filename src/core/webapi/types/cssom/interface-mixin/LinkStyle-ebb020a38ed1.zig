// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cssom.idl:62
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/LinkStyle",
    .name = "LinkStyle",
    .kind = .interface_mixin,
    .specification = "CSSOM",
    .source_file = "cssom.idl",
    .source_line = 62,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "interface-mixin/LinkStyle/attribute/sheet/ba23e8aef8fb0b50c6c4a0d8", .name = "sheet", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sheet\",\"static\":false,\"special\":[],\"type\":\"CSSStyleSheet?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSStyleSheet", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleSheet", .name = "CSSStyleSheet", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cssom.idl", .source_line = 63, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface_mixin,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
