// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-cascade.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSLayerStatementRule",
    .name = "CSSLayerStatementRule",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-cascade.idl",
    .source_line = 12,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "CSSRule",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSLayerStatementRule/attribute/nameList/9aa26a29aa565039a2cb7986", .name = "nameList", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"nameList\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<CSSOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-cascade.idl", .source_line = 13, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/css/CSSLayerStatementRule.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
