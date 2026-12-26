// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: performance-timeline.idl:47
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PerformanceObserverEntryList",
    .name = "PerformanceObserverEntryList",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "performance-timeline.idl",
    .source_line = 47,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PerformanceObserverEntryList/operation/getEntries/df3b8e475b77e293cad3744b", .name = "getEntries", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getEntries\",\"static\":false,\"special\":[],\"type\":\"PerformanceEntryList\",\"returnType\":\"PerformanceEntryList\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/PerformanceEntryList", .kind = .typedef, .native_kind = .typedef, .idl = "PerformanceEntryList", .name = "PerformanceEntryList", .nullable = false, .target = &.{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } }, .return_type = .{ .id = "webref/typedef/PerformanceEntryList", .kind = .typedef, .native_kind = .typedef, .idl = "PerformanceEntryList", .name = "PerformanceEntryList", .nullable = false, .target = &.{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } }, .arguments = &.{}, .default_value = "", .source_file = "performance-timeline.idl", .source_line = 48, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceObserverEntryList/operation/getEntriesByName/ddb4a182956d6cd35e34773b", .name = "getEntriesByName", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getEntriesByName\",\"static\":false,\"special\":[],\"type\":\"PerformanceEntryList\",\"returnType\":\"PerformanceEntryList\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"DOMString\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/PerformanceEntryList", .kind = .typedef, .native_kind = .typedef, .idl = "PerformanceEntryList", .name = "PerformanceEntryList", .nullable = false, .target = &.{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } }, .return_type = .{ .id = "webref/typedef/PerformanceEntryList", .kind = .typedef, .native_kind = .typedef, .idl = "PerformanceEntryList", .name = "PerformanceEntryList", .nullable = false, .target = &.{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } }, .arguments = &.{ .{ .name = "name", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "performance-timeline.idl", .source_line = 50, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceObserverEntryList/operation/getEntriesByType/779a9070a94eafe1a4971ff9", .name = "getEntriesByType", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getEntriesByType\",\"static\":false,\"special\":[],\"type\":\"PerformanceEntryList\",\"returnType\":\"PerformanceEntryList\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/PerformanceEntryList", .kind = .typedef, .native_kind = .typedef, .idl = "PerformanceEntryList", .name = "PerformanceEntryList", .nullable = false, .target = &.{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } }, .return_type = .{ .id = "webref/typedef/PerformanceEntryList", .kind = .typedef, .native_kind = .typedef, .idl = "PerformanceEntryList", .name = "PerformanceEntryList", .nullable = false, .target = &.{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "performance-timeline.idl", .source_line = 49, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/performance-timeline/PerformanceObserver.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
