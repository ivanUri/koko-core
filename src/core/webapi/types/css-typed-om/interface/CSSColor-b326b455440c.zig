// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:424
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSColor",
    .name = "CSSColor",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 424,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "LayoutWorklet", "PaintWorklet", "Window", "Worker" },
    .secure_context = false,
    .inheritance = "CSSColorValue",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "CSSColor/attribute/alpha/780987f333aec2fa13e9724d", .name = "alpha", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"alpha\",\"static\":false,\"special\":[],\"type\":\"CSSNumberish\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CSSNumberish", .kind = .typedef, .native_kind = .typedef, .idl = "CSSNumberish", .name = "CSSNumberish", .nullable = false, .target = &.{ .id = "union/11a6bbcdeb9ed84a2f79282e", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 428, .structural_status = .integrated }, structural.Member{ .id = "CSSColor/attribute/channels/efea3f8fcf41a65b1c9bd9af", .name = "channels", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"channels\",\"static\":false,\"special\":[],\"type\":\"ObservableArray<CSSColorPercent>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/ObservableArray", .kind = .generic, .native_kind = .sequence, .idl = "ObservableArray", .name = "ObservableArray", .nullable = false, .children = &.{.{ .id = "webref/typedef/CSSColorPercent", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorPercent", .name = "CSSColorPercent", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }} }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 427, .structural_status = .integrated }, structural.Member{ .id = "CSSColor/attribute/colorSpace/03194eb3986ba28c51e01aad", .name = "colorSpace", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"colorSpace\",\"static\":false,\"special\":[],\"type\":\"CSSKeywordish\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CSSKeywordish", .kind = .typedef, .native_kind = .typedef, .idl = "CSSKeywordish", .name = "CSSKeywordish", .nullable = false, .target = &.{ .id = "union/77314ea41cd78b50c54d0e37", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 426, .structural_status = .integrated }, structural.Member{ .id = "CSSColor/constructor/constructor/61424508977aa6b6faf9479a", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"CSSKeywordish\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"sequence<CSSColorPercent>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CSSNumberish\",\"optional\":true,\"variadic\":false,\"default\":\"1\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "colorSpace", .type = .{ .id = "webref/typedef/CSSKeywordish", .kind = .typedef, .native_kind = .typedef, .idl = "CSSKeywordish", .name = "CSSKeywordish", .nullable = false, .target = &.{ .id = "union/77314ea41cd78b50c54d0e37", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "channels", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{.{ .id = "webref/typedef/CSSColorPercent", .kind = .typedef, .native_kind = .typedef, .idl = "CSSColorPercent", .name = "CSSColorPercent", .nullable = false, .target = &.{ .id = "union/5aa9ea8e94e2df44e73c3a41", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }} }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "alpha", .type = .{ .id = "webref/typedef/CSSNumberish", .kind = .typedef, .native_kind = .typedef, .idl = "CSSNumberish", .name = "CSSNumberish", .nullable = false, .target = &.{ .id = "union/11a6bbcdeb9ed84a2f79282e", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .optional = true, .variadic = false, .default_value = "1", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 425, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
