// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: DOM-Style.idl:224
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RGBColor",
    .name = "RGBColor",
    .kind = .interface,
    .specification = "DOM",
    .source_file = "DOM-Style.idl",
    .source_line = 224,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "RGBColor/attribute/blue/457dd2014dff4879ed8e02e5", .name = "blue", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"blue\",\"static\":false,\"special\":[],\"type\":\"CSSPrimitiveValue\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSPrimitiveValue", .kind = .interface, .native_kind = .reference, .idl = "CSSPrimitiveValue", .name = "CSSPrimitiveValue", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 227, .structural_status = .integrated },
        structural.Member{ .id = "RGBColor/attribute/green/5a76c99621d06c615bcba7a2", .name = "green", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"green\",\"static\":false,\"special\":[],\"type\":\"CSSPrimitiveValue\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSPrimitiveValue", .kind = .interface, .native_kind = .reference, .idl = "CSSPrimitiveValue", .name = "CSSPrimitiveValue", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 226, .structural_status = .integrated },
        structural.Member{ .id = "RGBColor/attribute/red/7b9ef8535af68eaf2be29e4f", .name = "red", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"red\",\"static\":false,\"special\":[],\"type\":\"CSSPrimitiveValue\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSPrimitiveValue", .kind = .interface, .native_kind = .reference, .idl = "CSSPrimitiveValue", .name = "CSSPrimitiveValue", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "DOM-Style.idl", .source_line = 225, .structural_status = .integrated }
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
