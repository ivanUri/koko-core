// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-layout-api.idl:77
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/LayoutConstraintsOptions",
    .name = "LayoutConstraintsOptions",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "css-layout-api.idl",
    .source_line = 77,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/LayoutConstraintsOptions/dictionary-member/availableBlockSize/2c8f3ad3e4a9d80e608d4f29", .name = "availableBlockSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"availableBlockSize\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 79, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LayoutConstraintsOptions/dictionary-member/availableInlineSize/a79e2ac2ee368c5fc4e0bf2b", .name = "availableInlineSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"availableInlineSize\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 78, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LayoutConstraintsOptions/dictionary-member/blockFragmentationOffset/462501e548a59f5d657d9034", .name = "blockFragmentationOffset", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"blockFragmentationOffset\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 87, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LayoutConstraintsOptions/dictionary-member/blockFragmentationType/54a7d86a4b72798664a84f53", .name = "blockFragmentationType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"blockFragmentationType\",\"static\":false,\"special\":[],\"type\":\"BlockFragmentationType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/BlockFragmentationType", .kind = .enum, .native_kind = .enum, .idl = "BlockFragmentationType", .name = "BlockFragmentationType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"none\"", .source_file = "css-layout-api.idl", .source_line = 88, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LayoutConstraintsOptions/dictionary-member/data/0a0aefb5e60282c9eb003100", .name = "data", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 90, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LayoutConstraintsOptions/dictionary-member/fixedBlockSize/a675b6d53c7cb125cf03d1d0", .name = "fixedBlockSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"fixedBlockSize\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 82, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LayoutConstraintsOptions/dictionary-member/fixedInlineSize/0710651f845c17957c352387", .name = "fixedInlineSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"fixedInlineSize\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 81, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LayoutConstraintsOptions/dictionary-member/percentageBlockSize/cbfca4c9a442aaafcfa2c340", .name = "percentageBlockSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"percentageBlockSize\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 85, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/LayoutConstraintsOptions/dictionary-member/percentageInlineSize/491a672ac6ac37ec45531452", .name = "percentageInlineSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"percentageInlineSize\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 84, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
