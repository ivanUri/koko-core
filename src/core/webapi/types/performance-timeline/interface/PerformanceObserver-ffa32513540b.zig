// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: performance-timeline.idl:28
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PerformanceObserver",
    .name = "PerformanceObserver",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "performance-timeline.idl",
    .source_line = 28,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PerformanceObserver/attribute/supportedEntryTypes/22fbdc2e30acb570c3e574f8", .name = "supportedEntryTypes", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"supportedEntryTypes\",\"static\":true,\"special\":[],\"type\":\"FrozenArray<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = true, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "performance-timeline.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceObserver/constructor/constructor/3f6199e5575a2733f5202b80", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"PerformanceObserverCallback\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "callback", .type = .{ .id = "webref/callback/PerformanceObserverCallback", .kind = .callback, .native_kind = .callback, .idl = "PerformanceObserverCallback", .name = "PerformanceObserverCallback", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "performance-timeline.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceObserver/operation/disconnect/66d641eaabf15f9efb01e79f", .name = "disconnect", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"disconnect\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "performance-timeline.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceObserver/operation/observe/10be3f5ecd25b53e3ef153ee", .name = "observe", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"observe\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"PerformanceObserverInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/PerformanceObserverInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PerformanceObserverInit", .name = "PerformanceObserverInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "performance-timeline.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "PerformanceObserver/operation/takeRecords/ddf2608c1c5571ca569049aa", .name = "takeRecords", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"takeRecords\",\"static\":false,\"special\":[],\"type\":\"PerformanceEntryList\",\"returnType\":\"PerformanceEntryList\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/PerformanceEntryList", .kind = .typedef, .native_kind = .typedef, .idl = "PerformanceEntryList", .name = "PerformanceEntryList", .nullable = false, .target = &.{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } }, .return_type = .{ .id = "webref/typedef/PerformanceEntryList", .kind = .typedef, .native_kind = .typedef, .idl = "PerformanceEntryList", .name = "PerformanceEntryList", .nullable = false, .target = &.{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } }, .arguments = &.{}, .default_value = "", .source_file = "performance-timeline.idl", .source_line = 32, .structural_status = .integrated }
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
