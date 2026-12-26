// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: prompt-api.idl:63
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/LanguageModelParams",
    .name = "LanguageModelParams",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "prompt-api.idl",
    .source_line = 63,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "LanguageModelParams/attribute/defaultTemperature/ebf9227f0db76860cb7d9b9b", .name = "defaultTemperature", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"defaultTemperature\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 66, .structural_status = .integrated },
        structural.Member{ .id = "LanguageModelParams/attribute/defaultTopK/591924e880aecdbd2ea38035", .name = "defaultTopK", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"defaultTopK\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 64, .structural_status = .integrated },
        structural.Member{ .id = "LanguageModelParams/attribute/maxTemperature/110b3cf198169a9519f24d61", .name = "maxTemperature", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"maxTemperature\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 67, .structural_status = .integrated },
        structural.Member{ .id = "LanguageModelParams/attribute/maxTopK/62007f3a66617fb789a988da", .name = "maxTopK", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"maxTopK\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "prompt-api.idl", .source_line = 65, .structural_status = .integrated }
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
