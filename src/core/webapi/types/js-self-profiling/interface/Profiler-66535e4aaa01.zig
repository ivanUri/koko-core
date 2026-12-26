// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: js-self-profiling.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Profiler",
    .name = "Profiler",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "js-self-profiling.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Profiler/attribute/sampleInterval/f1186d0909f95f8763337f6d", .name = "sampleInterval", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sampleInterval\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "js-self-profiling.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "Profiler/attribute/stopped/d43920aaf1faac8c02b5ab58", .name = "stopped", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"stopped\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "js-self-profiling.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "Profiler/constructor/constructor/33bc95392645bc74777061c5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"ProfilerInitOptions\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/ProfilerInitOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "ProfilerInitOptions", .name = "ProfilerInitOptions", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "js-self-profiling.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "Profiler/operation/stop/24464ed6f9d48a8e829f6eea", .name = "stop", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"stop\",\"static\":false,\"special\":[],\"type\":\"Promise<ProfilerTrace>\",\"returnType\":\"Promise<ProfilerTrace>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/ProfilerTrace", .kind = .dictionary, .native_kind = .dictionary, .idl = "ProfilerTrace", .name = "ProfilerTrace", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/ProfilerTrace", .kind = .dictionary, .native_kind = .dictionary, .idl = "ProfilerTrace", .name = "ProfilerTrace", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "js-self-profiling.idl", .source_line = 12, .structural_status = .integrated }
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
