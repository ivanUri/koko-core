// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:406
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSOKLab",
    .name = "CSSOKLab",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 406,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "LayoutWorklet", "PaintWorklet", "Window", "Worker" },
    .secure_context = false,
    .inheritance = "CSSColorValue",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSOKLab/attribute/a/ca34c36d0a0f87adde526ac0", .name = "a", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"a\",\"static\":false,\"special\":[],\"type\":\"CSSColorNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CSSColorNumber", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorNumber", .name = "CSSColorNumber", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 409, .structural_status = .integrated },
        structural.Member{ .id = "CSSOKLab/attribute/alpha/780987f333aec2fa13e9724d", .name = "alpha", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"alpha\",\"static\":false,\"special\":[],\"type\":\"CSSColorPercent\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CSSColorPercent", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorPercent", .name = "CSSColorPercent", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 411, .structural_status = .integrated },
        structural.Member{ .id = "CSSOKLab/attribute/b/96cac83f7d119df30998ae37", .name = "b", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"b\",\"static\":false,\"special\":[],\"type\":\"CSSColorNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CSSColorNumber", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorNumber", .name = "CSSColorNumber", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 410, .structural_status = .integrated },
        structural.Member{ .id = "CSSOKLab/attribute/l/47238e975667b2c66e458cbb", .name = "l", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"l\",\"static\":false,\"special\":[],\"type\":\"CSSColorPercent\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CSSColorPercent", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorPercent", .name = "CSSColorPercent", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 408, .structural_status = .integrated },
        structural.Member{ .id = "CSSOKLab/constructor/constructor/d284cb14c294c9792beed962", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"CSSColorPercent\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CSSColorNumber\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CSSColorNumber\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CSSColorPercent\",\"optional\":true,\"variadic\":false,\"default\":\"1\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "l", .type = .{ .id = "webref/typedef/CSSColorPercent", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorPercent", .name = "CSSColorPercent", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "a", .type = .{ .id = "webref/typedef/CSSColorNumber", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorNumber", .name = "CSSColorNumber", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "b", .type = .{ .id = "webref/typedef/CSSColorNumber", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorNumber", .name = "CSSColorNumber", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "alpha", .type = .{ .id = "webref/typedef/CSSColorPercent", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorPercent", .name = "CSSColorPercent", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = true, .variadic = false, .default_value = "1", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 407, .structural_status = .integrated }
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
