// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: attribution.idl:26
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AttributionImpressionOptions",
    .name = "AttributionImpressionOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "attribution.idl",
    .source_line = 26,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AttributionImpressionOptions/dictionary-member/conversionCallers/7feffba39d82eb9f0164df7f", .name = "conversionCallers", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"conversionCallers\",\"static\":false,\"special\":[],\"type\":\"sequence<USVString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "attribution.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AttributionImpressionOptions/dictionary-member/conversionSites/5cc3ff55b8cae45a2c1ca62e", .name = "conversionSites", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"conversionSites\",\"static\":false,\"special\":[],\"type\":\"sequence<USVString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "attribution.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AttributionImpressionOptions/dictionary-member/histogramIndex/3f5dd4caaf452ddbfec93b8e", .name = "histogramIndex", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"histogramIndex\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "attribution.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AttributionImpressionOptions/dictionary-member/lifetimeDays/ef4fc57a07a28a4bf97288a2", .name = "lifetimeDays", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"lifetimeDays\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "30", .source_file = "attribution.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AttributionImpressionOptions/dictionary-member/matchValue/04fe038998b5abc7ae580728", .name = "matchValue", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"matchValue\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "attribution.idl", .source_line = 28, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AttributionImpressionOptions/dictionary-member/priority/ce5356267124fe4c81e50c52", .name = "priority", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"priority\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "attribution.idl", .source_line = 32, .structural_status = .integrated }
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
