// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-conditional-5.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSContainerRule",
    .name = "CSSContainerRule",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-conditional-5.idl",
    .source_line = 12,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "CSSConditionRule",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSContainerRule/attribute/conditions/3717daa1069403507b11da0b", .name = "conditions", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"conditions\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<CSSContainerCondition>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/CSSContainerCondition", .kind = .dictionary, .native_kind = .dictionary, .idl = "CSSContainerCondition", .name = "CSSContainerCondition", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-conditional-5.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "CSSContainerRule/attribute/containerName/0bf1dbfb9dd81e13602d71ba", .name = "containerName", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"containerName\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-conditional-5.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "CSSContainerRule/attribute/containerQuery/f4eeb433bb411f18154eceea", .name = "containerQuery", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"containerQuery\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-conditional-5.idl", .source_line = 14, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/css/CSSContainerRule.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
