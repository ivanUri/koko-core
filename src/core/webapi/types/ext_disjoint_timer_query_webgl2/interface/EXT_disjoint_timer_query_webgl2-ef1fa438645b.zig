// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: EXT_disjoint_timer_query_webgl2.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/EXT_disjoint_timer_query_webgl2",
    .name = "EXT_disjoint_timer_query_webgl2",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "EXT_disjoint_timer_query_webgl2.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "EXT_disjoint_timer_query_webgl2/constant/GPU_DISJOINT_EXT/f9907a56d748fe0678a905df", .name = "GPU_DISJOINT_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"GPU_DISJOINT_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_disjoint_timer_query_webgl2.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "EXT_disjoint_timer_query_webgl2/constant/QUERY_COUNTER_BITS_EXT/54129a445019b8776b98c581", .name = "QUERY_COUNTER_BITS_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"QUERY_COUNTER_BITS_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_disjoint_timer_query_webgl2.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "EXT_disjoint_timer_query_webgl2/constant/TIME_ELAPSED_EXT/9be7e638dda9fff7b385d518", .name = "TIME_ELAPSED_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"TIME_ELAPSED_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_disjoint_timer_query_webgl2.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "EXT_disjoint_timer_query_webgl2/constant/TIMESTAMP_EXT/b557fed7c135ee0875b964f5", .name = "TIMESTAMP_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"TIMESTAMP_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_disjoint_timer_query_webgl2.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "EXT_disjoint_timer_query_webgl2/operation/queryCounterEXT/a7ccaab1cd3977d1366f94d9", .name = "queryCounterEXT", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"queryCounterEXT\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"WebGLQuery\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"GLenum\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "query", .type = .{ .id = "webref/interface/WebGLQuery", .kind = .interface, .native_kind = .reference, .idl = "WebGLQuery", .name = "WebGLQuery", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "target", .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "EXT_disjoint_timer_query_webgl2.idl", .source_line = 13, .structural_status = .integrated }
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
