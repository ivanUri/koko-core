// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: geometry.idl:69
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/DOMRect",
    .name = "DOMRect",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "geometry.idl",
    .source_line = 69,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "DOMRectReadOnly",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "DOMRect/attribute/height/68570ad5534baac206553bbb", .name = "height", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"height\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geometry.idl", .source_line = 78, .structural_status = .integrated },
        structural.Member{ .id = "DOMRect/attribute/width/983fbe38e91fa21974da60e7", .name = "width", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"width\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geometry.idl", .source_line = 77, .structural_status = .integrated },
        structural.Member{ .id = "DOMRect/attribute/x/4f0906128504dcce26d56686", .name = "x", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"x\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geometry.idl", .source_line = 75, .structural_status = .integrated },
        structural.Member{ .id = "DOMRect/attribute/y/d2b31fdba5014c81b0b6219a", .name = "y", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"y\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geometry.idl", .source_line = 76, .structural_status = .integrated },
        structural.Member{ .id = "DOMRect/constructor/constructor/20826da2b8b280ee92a61106", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"unrestricted double\",\"optional\":true,\"variadic\":false,\"default\":\"0\",\"extendedAttributes\":[]},{\"type\":\"unrestricted double\",\"optional\":true,\"variadic\":false,\"default\":\"0\",\"extendedAttributes\":[]},{\"type\":\"unrestricted double\",\"optional\":true,\"variadic\":false,\"default\":\"0\",\"extendedAttributes\":[]},{\"type\":\"unrestricted double\",\"optional\":true,\"variadic\":false,\"default\":\"0\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "x", .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .optional = true, .variadic = false, .default_value = "0", .extended_attributes_json = "[]" }, .{ .name = "y", .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .optional = true, .variadic = false, .default_value = "0", .extended_attributes_json = "[]" }, .{ .name = "width", .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .optional = true, .variadic = false, .default_value = "0", .extended_attributes_json = "[]" }, .{ .name = "height", .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .optional = true, .variadic = false, .default_value = "0", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "geometry.idl", .source_line = 70, .structural_status = .integrated },
        structural.Member{ .id = "DOMRect/operation/fromRect/3504a4e2b3d2f8031335f7ca", .name = "fromRect", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"fromRect\",\"static\":true,\"special\":[],\"type\":\"DOMRect\",\"returnType\":\"DOMRect\",\"arguments\":[{\"type\":\"DOMRectInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = true, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMRect", .kind = .interface, .native_kind = .reference, .idl = "DOMRect", .name = "DOMRect", .nullable = false }, .return_type = .{ .id = "webref/interface/DOMRect", .kind = .interface, .native_kind = .reference, .idl = "DOMRect", .name = "DOMRect", .nullable = false }, .arguments = &.{ .{ .name = "other", .type = .{ .id = "webref/dictionary/DOMRectInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DOMRectInit", .name = "DOMRectInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "geometry.idl", .source_line = 73, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/dom/DOMRect.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
