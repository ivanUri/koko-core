// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-layout-api.idl:59
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/LayoutConstraints",
    .name = "LayoutConstraints",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-layout-api.idl",
    .source_line = 59,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "LayoutWorklet" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "LayoutConstraints/attribute/availableBlockSize/e54d636b30beb77e07ffaf0b", .name = "availableBlockSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"availableBlockSize\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 61, .structural_status = .integrated },
        structural.Member{ .id = "LayoutConstraints/attribute/availableInlineSize/d9c93d68398888e94349286f", .name = "availableInlineSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"availableInlineSize\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 60, .structural_status = .integrated },
        structural.Member{ .id = "LayoutConstraints/attribute/blockFragmentationOffset/ddba52f68d2028ac10f4d73c", .name = "blockFragmentationOffset", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"blockFragmentationOffset\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 69, .structural_status = .integrated },
        structural.Member{ .id = "LayoutConstraints/attribute/blockFragmentationType/06a67d35e34863036793793f", .name = "blockFragmentationType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"blockFragmentationType\",\"static\":false,\"special\":[],\"type\":\"BlockFragmentationType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/BlockFragmentationType", .kind = .enum, .native_kind = .enum, .idl = "BlockFragmentationType", .name = "BlockFragmentationType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 70, .structural_status = .integrated },
        structural.Member{ .id = "LayoutConstraints/attribute/data/93602bbe7988577ec200893a", .name = "data", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 72, .structural_status = .integrated },
        structural.Member{ .id = "LayoutConstraints/attribute/fixedBlockSize/591cbe8d3998f44bc8894694", .name = "fixedBlockSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"fixedBlockSize\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 64, .structural_status = .integrated },
        structural.Member{ .id = "LayoutConstraints/attribute/fixedInlineSize/56cd315bf954afddbfe58314", .name = "fixedInlineSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"fixedInlineSize\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 63, .structural_status = .integrated },
        structural.Member{ .id = "LayoutConstraints/attribute/percentageBlockSize/99512c3ada1a10fc3af374ab", .name = "percentageBlockSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"percentageBlockSize\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 67, .structural_status = .integrated },
        structural.Member{ .id = "LayoutConstraints/attribute/percentageInlineSize/2cc3da8fccd6732ad3da5505", .name = "percentageInlineSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"percentageInlineSize\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 66, .structural_status = .integrated }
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
