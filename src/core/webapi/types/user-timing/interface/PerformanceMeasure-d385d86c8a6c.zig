// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: user-timing.idl:32
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PerformanceMeasure",
    .name = "PerformanceMeasure",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "user-timing.idl",
    .source_line = 32,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "PerformanceEntry",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "PerformanceMeasure/attribute/detail/34009eb3c2ccaa7a5f211028", .name = "detail", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"detail\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "user-timing.idl", .source_line = 33, .structural_status = .integrated }},
    .owner = "src/core/webapi/modules/performance-timeline/Performance.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
