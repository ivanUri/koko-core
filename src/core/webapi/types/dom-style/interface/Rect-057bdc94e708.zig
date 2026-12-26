// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: DOM-Style.idl:231
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Rect",
    .name = "Rect",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "DOM-Style.idl",
    .source_line = 231,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Rect/attribute/bottom/a101a216c5e051919e450f87", .name = "bottom", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"bottom\",\"static\":false,\"special\":[],\"type\":\"CSSPrimitiveValue\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSPrimitiveValue", .kind = .interface, .native_kind = .reference, .idl = "CSSPrimitiveValue", .name = "CSSPrimitiveValue", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 234, .structural_status = .integrated },
        structural.Member{ .id = "Rect/attribute/left/a14d1c5b181b7399c0e2b493", .name = "left", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"left\",\"static\":false,\"special\":[],\"type\":\"CSSPrimitiveValue\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSPrimitiveValue", .kind = .interface, .native_kind = .reference, .idl = "CSSPrimitiveValue", .name = "CSSPrimitiveValue", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 235, .structural_status = .integrated },
        structural.Member{ .id = "Rect/attribute/right/4d3c152480ab4dcf873dc3ff", .name = "right", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"right\",\"static\":false,\"special\":[],\"type\":\"CSSPrimitiveValue\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSPrimitiveValue", .kind = .interface, .native_kind = .reference, .idl = "CSSPrimitiveValue", .name = "CSSPrimitiveValue", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 233, .structural_status = .integrated },
        structural.Member{ .id = "Rect/attribute/top/bbcd5dcc4e411a298e0672c2", .name = "top", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"top\",\"static\":false,\"special\":[],\"type\":\"CSSPrimitiveValue\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSPrimitiveValue", .kind = .interface, .native_kind = .reference, .idl = "CSSPrimitiveValue", .name = "CSSPrimitiveValue", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 232, .structural_status = .integrated }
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
