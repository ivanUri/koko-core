// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2440
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ParseHTMLUnsafeOptions",
    .name = "ParseHTMLUnsafeOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2440,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/ParseHTMLUnsafeOptions/operation/anonymous/63e517c9696e05f9f6e04111", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(Sanitizer or SanitizerConfig or SanitizerPresets)\",\"returnType\":\"(Sanitizer or SanitizerConfig or SanitizerPresets)\",\"arguments\":[{\"type\":\"Sanitizer or SanitizerConfig or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "union/532a068c983c8dd4a5ce5a87", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/Sanitizer", .kind = .interface, .native_kind = .reference, .idl = "Sanitizer", .name = "Sanitizer", .nullable = false }, .{ .id = "webref/dictionary/SanitizerConfig", .kind = .dictionary, .native_kind = .dictionary, .idl = "SanitizerConfig", .name = "SanitizerConfig", .nullable = false }, .{ .id = "webref/enum/SanitizerPresets", .kind = .@"enum", .native_kind = .@"enum", .idl = "SanitizerPresets", .name = "SanitizerPresets", .nullable = false } } }, .return_type = .{ .id = "union/40de5f1f682ac0145cc75d43", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/Sanitizer", .kind = .interface, .native_kind = .reference, .idl = "Sanitizer", .name = "Sanitizer", .nullable = false }, .{ .id = "webref/dictionary/SanitizerConfig", .kind = .dictionary, .native_kind = .dictionary, .idl = "SanitizerConfig", .name = "SanitizerConfig", .nullable = false }, .{ .id = "webref/enum/SanitizerPresets", .kind = .@"enum", .native_kind = .@"enum", .idl = "SanitizerPresets", .name = "SanitizerPresets", .nullable = false } } }, .arguments = &.{.{ .name = "SanitizerPresets", .type = .{ .id = "external/Sanitizer or SanitizerConfig or", .kind = .external, .native_kind = .reference, .idl = "Sanitizer or SanitizerConfig or", .name = "Sanitizer or SanitizerConfig or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }}, .default_value = "", .source_file = "html.idl", .source_line = 2441, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
