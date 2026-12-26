// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: geometry.idl:27
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/DOMPoint",
    .name = "DOMPoint",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "geometry.idl",
    .source_line = 27,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "DOMPointReadOnly",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "DOMPoint/attribute/w/ba4cc51afe6fc056b1d8da12", .name = "w", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"w\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geometry.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "DOMPoint/attribute/x/4f0906128504dcce26d56686", .name = "x", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"x\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geometry.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "DOMPoint/attribute/y/d2b31fdba5014c81b0b6219a", .name = "y", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"y\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geometry.idl", .source_line = 34, .structural_status = .integrated },
        structural.Member{ .id = "DOMPoint/attribute/z/e08aa58aa19195640187e1e4", .name = "z", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"z\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "geometry.idl", .source_line = 35, .structural_status = .integrated },
        structural.Member{ .id = "DOMPoint/constructor/constructor/20826da2b8b280ee92a61106", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"unrestricted double\",\"optional\":true,\"variadic\":false,\"default\":\"0\",\"extendedAttributes\":[]},{\"type\":\"unrestricted double\",\"optional\":true,\"variadic\":false,\"default\":\"0\",\"extendedAttributes\":[]},{\"type\":\"unrestricted double\",\"optional\":true,\"variadic\":false,\"default\":\"0\",\"extendedAttributes\":[]},{\"type\":\"unrestricted double\",\"optional\":true,\"variadic\":false,\"default\":\"1\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "x", .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .optional = true, .variadic = false, .default_value = "0", .extended_attributes_json = "[]" }, .{ .name = "y", .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .optional = true, .variadic = false, .default_value = "0", .extended_attributes_json = "[]" }, .{ .name = "z", .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .optional = true, .variadic = false, .default_value = "0", .extended_attributes_json = "[]" }, .{ .name = "w", .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .optional = true, .variadic = false, .default_value = "1", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "geometry.idl", .source_line = 28, .structural_status = .integrated },
        structural.Member{ .id = "DOMPoint/operation/fromPoint/609e7752962e3d66b5e5f80e", .name = "fromPoint", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"fromPoint\",\"static\":true,\"special\":[],\"type\":\"DOMPoint\",\"returnType\":\"DOMPoint\",\"arguments\":[{\"type\":\"DOMPointInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = true, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMPoint", .kind = .interface, .native_kind = .reference, .idl = "DOMPoint", .name = "DOMPoint", .nullable = false }, .return_type = .{ .id = "webref/interface/DOMPoint", .kind = .interface, .native_kind = .reference, .idl = "DOMPoint", .name = "DOMPoint", .nullable = false }, .arguments = &.{ .{ .name = "other", .type = .{ .id = "webref/dictionary/DOMPointInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DOMPointInit", .name = "DOMPointInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "geometry.idl", .source_line = 31, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/dom/DOMPoint.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
