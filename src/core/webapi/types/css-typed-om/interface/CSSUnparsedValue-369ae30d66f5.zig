// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:43
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSUnparsedValue",
    .name = "CSSUnparsedValue",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 43,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "LayoutWorklet", "PaintWorklet", "Window", "Worker" },
    .secure_context = false,
    .inheritance = "CSSStyleValue",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSUnparsedValue/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 46, .structural_status = .integrated },
        structural.Member{ .id = "CSSUnparsedValue/constructor/constructor/11f255ffaebb590ea9d0384a", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"sequence<CSSUnparsedSegment>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "members", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/typedef/CSSUnparsedSegment", .kind = .typedef, .native_kind = .typedef, .idl = "CSSUnparsedSegment", .name = "CSSUnparsedSegment", .nullable = false, .target = &.{ .id = "union/ca055c6d1c0e1c982de193ce", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 44, .structural_status = .integrated },
        structural.Member{ .id = "CSSUnparsedValue/iterable/anonymous/6ec87e18cdf70949d18b7f22", .name = "iterable", .kind = .iterable, .signature = "{\"kind\":\"iterable\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"CSSUnparsedSegment\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CSSUnparsedSegment", .kind = .typedef, .native_kind = .typedef, .idl = "CSSUnparsedSegment", .name = "CSSUnparsedSegment", .nullable = false, .target = &.{ .id = "union/ca055c6d1c0e1c982de193ce", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 45, .structural_status = .integrated },
        structural.Member{ .id = "CSSUnparsedValue/operation/CSSUnparsedSegment/e6743c35454e5fa5ee8c8e66", .name = "CSSUnparsedSegment", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"CSSUnparsedSegment\",\"static\":false,\"special\":[\"getter\"],\"type\":\"\",\"returnType\":\"\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 47, .structural_status = .integrated },
        structural.Member{ .id = "CSSUnparsedValue/operation/undefined/26463ab69017d91507d62a4e", .name = "undefined", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"undefined\",\"static\":false,\"special\":[\"setter\"],\"type\":\"\",\"returnType\":\"\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CSSUnparsedSegment\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "val", .type = .{ .id = "webref/typedef/CSSUnparsedSegment", .kind = .typedef, .native_kind = .typedef, .idl = "CSSUnparsedSegment", .name = "CSSUnparsedSegment", .nullable = false, .target = &.{ .id = "union/ca055c6d1c0e1c982de193ce", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 48, .structural_status = .integrated }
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
