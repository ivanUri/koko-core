// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-masking.idl:13
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGMaskElement",
    .name = "SVGMaskElement",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-masking.idl",
    .source_line = 13,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "SVGElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SVGMaskElement/attribute/height/68570ad5534baac206553bbb", .name = "height", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"height\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-masking.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "SVGMaskElement/attribute/maskContentUnits/2dee67b8897b506e33ad00bf", .name = "maskContentUnits", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"maskContentUnits\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedEnumeration\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedEnumeration", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedEnumeration", .name = "SVGAnimatedEnumeration", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-masking.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "SVGMaskElement/attribute/maskUnits/2101c2231fb2da55daddab04", .name = "maskUnits", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"maskUnits\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedEnumeration\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedEnumeration", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedEnumeration", .name = "SVGAnimatedEnumeration", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-masking.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "SVGMaskElement/attribute/width/983fbe38e91fa21974da60e7", .name = "width", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"width\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-masking.idl", .source_line = 18, .structural_status = .integrated },
        structural.Member{ .id = "SVGMaskElement/attribute/x/4f0906128504dcce26d56686", .name = "x", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"x\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-masking.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "SVGMaskElement/attribute/y/d2b31fdba5014c81b0b6219a", .name = "y", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"y\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-masking.idl", .source_line = 17, .structural_status = .integrated }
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
