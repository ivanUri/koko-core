// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:281
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/GetSVGDocument",
    .name = "GetSVGDocument",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 281,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "interface-mixin/GetSVGDocument/operation/getSVGDocument/78625174f9b29f6216c296c9", .name = "getSVGDocument", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getSVGDocument\",\"static\":false,\"special\":[],\"type\":\"Document\",\"returnType\":\"Document\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Document", .kind = .interface, .native_kind = .reference, .idl = "Document", .name = "Document", .nullable = false }, .return_type = .{ .id = "webref/interface/Document", .kind = .interface, .native_kind = .reference, .idl = "Document", .name = "Document", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 282, .structural_status = .integrated }},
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
