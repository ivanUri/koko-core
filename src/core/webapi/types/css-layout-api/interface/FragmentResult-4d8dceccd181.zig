// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-layout-api.idl:136
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/FragmentResult",
    .name = "FragmentResult",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-layout-api.idl",
    .source_line = 136,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "LayoutWorklet" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "FragmentResult/attribute/blockSize/14663e17188439de90d43190", .name = "blockSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"blockSize\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 139, .structural_status = .integrated },
        structural.Member{ .id = "FragmentResult/attribute/inlineSize/c7161f2a3436cdef7f9d0b9f", .name = "inlineSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"inlineSize\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 138, .structural_status = .integrated },
        structural.Member{ .id = "FragmentResult/constructor/constructor/555f5205a82d86c1d43b5f48", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"FragmentResultOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/FragmentResultOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "FragmentResultOptions", .name = "FragmentResultOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 137, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
