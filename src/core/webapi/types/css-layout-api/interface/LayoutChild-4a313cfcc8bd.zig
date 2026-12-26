// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-layout-api.idl:32
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/LayoutChild",
    .name = "LayoutChild",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-layout-api.idl",
    .source_line = 32,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "LayoutWorklet" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "LayoutChild/attribute/styleMap/45e15ac990e7121e47e646db", .name = "styleMap", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"styleMap\",\"static\":false,\"special\":[],\"type\":\"StylePropertyMapReadOnly\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/StylePropertyMapReadOnly", .kind = .interface, .native_kind = .reference, .idl = "StylePropertyMapReadOnly", .name = "StylePropertyMapReadOnly", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "LayoutChild/operation/intrinsicSizes/7f9ca4c7981fd875eae4c579", .name = "intrinsicSizes", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"intrinsicSizes\",\"static\":false,\"special\":[],\"type\":\"Promise<IntrinsicSizes>\",\"returnType\":\"Promise<IntrinsicSizes>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/IntrinsicSizes", .kind = .interface, .native_kind = .reference, .idl = "IntrinsicSizes", .name = "IntrinsicSizes", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/IntrinsicSizes", .kind = .interface, .native_kind = .reference, .idl = "IntrinsicSizes", .name = "IntrinsicSizes", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 35, .structural_status = .integrated },
        structural.Member{ .id = "LayoutChild/operation/layoutNextFragment/0a383f5863768d9a92c4d9bb", .name = "layoutNextFragment", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"layoutNextFragment\",\"static\":false,\"special\":[],\"type\":\"Promise<LayoutFragment>\",\"returnType\":\"Promise<LayoutFragment>\",\"arguments\":[{\"type\":\"LayoutConstraintsOptions\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"ChildBreakToken\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/LayoutFragment", .kind = .interface, .native_kind = .reference, .idl = "LayoutFragment", .name = "LayoutFragment", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/LayoutFragment", .kind = .interface, .native_kind = .reference, .idl = "LayoutFragment", .name = "LayoutFragment", .nullable = false } } }, .arguments = &.{ .{ .name = "constraints", .type = .{ .id = "webref/dictionary/LayoutConstraintsOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "LayoutConstraintsOptions", .name = "LayoutConstraintsOptions", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "breakToken", .type = .{ .id = "webref/interface/ChildBreakToken", .kind = .interface, .native_kind = .reference, .idl = "ChildBreakToken", .name = "ChildBreakToken", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 36, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
