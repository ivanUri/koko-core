// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: filter-effects.idl:291
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGFEOffsetElement",
    .name = "SVGFEOffsetElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "filter-effects.idl",
    .source_line = 291,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "SVGElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SVGFEOffsetElement/attribute/dx/5ee8090fbbdcfdd44428e992", .name = "dx", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"dx\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedNumber", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedNumber", .name = "SVGAnimatedNumber", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 293, .structural_status = .integrated },
        structural.Member{ .id = "SVGFEOffsetElement/attribute/dy/887b1dc820b37c31765d93f9", .name = "dy", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"dy\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedNumber\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedNumber", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedNumber", .name = "SVGAnimatedNumber", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 294, .structural_status = .integrated },
        structural.Member{ .id = "SVGFEOffsetElement/attribute/height/68570ad5534baac206553bbb", .name = "height", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"height\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "SVGFEOffsetElement/attribute/in1/2ac837f224c063b074ec5b5d", .name = "in1", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"in1\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedString", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedString", .name = "SVGAnimatedString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 292, .structural_status = .integrated },
        structural.Member{ .id = "SVGFEOffsetElement/attribute/result/5bcc6134da43f4d9874a2c73", .name = "result", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"result\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedString", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedString", .name = "SVGAnimatedString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "SVGFEOffsetElement/attribute/width/983fbe38e91fa21974da60e7", .name = "width", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"width\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "SVGFEOffsetElement/attribute/x/4f0906128504dcce26d56686", .name = "x", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"x\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "SVGFEOffsetElement/attribute/y/d2b31fdba5014c81b0b6219a", .name = "y", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"y\",\"static\":false,\"special\":[],\"type\":\"SVGAnimatedLength\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SVGAnimatedLength", .kind = .interface, .native_kind = .reference, .idl = "SVGAnimatedLength", .name = "SVGAnimatedLength", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "filter-effects.idl", .source_line = 18, .structural_status = .integrated }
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
