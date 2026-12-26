// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:370
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSHSL",
    .name = "CSSHSL",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 370,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "LayoutWorklet", "PaintWorklet", "Window", "Worker" },
    .secure_context = false,
    .inheritance = "CSSColorValue",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSHSL/attribute/alpha/780987f333aec2fa13e9724d", .name = "alpha", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"alpha\",\"static\":false,\"special\":[],\"type\":\"CSSColorPercent\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CSSColorPercent", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorPercent", .name = "CSSColorPercent", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 375, .structural_status = .integrated },
        structural.Member{ .id = "CSSHSL/attribute/h/b00e6c6b57596048932a540a", .name = "h", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"h\",\"static\":false,\"special\":[],\"type\":\"CSSColorAngle\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CSSColorAngle", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorAngle", .name = "CSSColorAngle", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 372, .structural_status = .integrated },
        structural.Member{ .id = "CSSHSL/attribute/l/47238e975667b2c66e458cbb", .name = "l", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"l\",\"static\":false,\"special\":[],\"type\":\"CSSColorPercent\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CSSColorPercent", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorPercent", .name = "CSSColorPercent", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 374, .structural_status = .integrated },
        structural.Member{ .id = "CSSHSL/attribute/s/20eb91d20fc3a149d0fc8619", .name = "s", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"s\",\"static\":false,\"special\":[],\"type\":\"CSSColorPercent\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CSSColorPercent", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorPercent", .name = "CSSColorPercent", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 373, .structural_status = .integrated },
        structural.Member{ .id = "CSSHSL/constructor/constructor/bb92161c9729e4d1d9c7f76e", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"CSSColorAngle\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CSSColorPercent\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CSSColorPercent\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CSSColorPercent\",\"optional\":true,\"variadic\":false,\"default\":\"1\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "h", .type = .{ .id = "webref/typedef/CSSColorAngle", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorAngle", .name = "CSSColorAngle", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "s", .type = .{ .id = "webref/typedef/CSSColorPercent", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorPercent", .name = "CSSColorPercent", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "l", .type = .{ .id = "webref/typedef/CSSColorPercent", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorPercent", .name = "CSSColorPercent", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "alpha", .type = .{ .id = "webref/typedef/CSSColorPercent", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorPercent", .name = "CSSColorPercent", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = true, .variadic = false, .default_value = "1", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 371, .structural_status = .integrated }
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
