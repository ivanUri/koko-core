// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: navigation-timing.idl:69
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PerformanceNavigation",
    .name = "PerformanceNavigation",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "navigation-timing.idl",
    .source_line = 69,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "PerformanceNavigation/attribute/redirectCount/b78d77fb6410e85d58e6850c", .name = "redirectCount", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"redirectCount\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "navigation-timing.idl", .source_line = 75, .structural_status = .integrated },
        .{ .id = "PerformanceNavigation/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "navigation-timing.idl", .source_line = 74, .structural_status = .integrated },
        .{ .id = "PerformanceNavigation/constant/TYPE_BACK_FORWARD/84460e4f4279e86205614823", .name = "TYPE_BACK_FORWARD", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"TYPE_BACK_FORWARD\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "navigation-timing.idl", .source_line = 72, .structural_status = .integrated },
        .{ .id = "PerformanceNavigation/constant/TYPE_NAVIGATE/c64416b40b1dc80848706842", .name = "TYPE_NAVIGATE", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"TYPE_NAVIGATE\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "navigation-timing.idl", .source_line = 70, .structural_status = .integrated },
        .{ .id = "PerformanceNavigation/constant/TYPE_RELOAD/4a61589e4afe45873bf2762d", .name = "TYPE_RELOAD", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"TYPE_RELOAD\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "navigation-timing.idl", .source_line = 71, .structural_status = .integrated },
        .{ .id = "PerformanceNavigation/constant/TYPE_RESERVED/df92ee594dd492680d0cda03", .name = "TYPE_RESERVED", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"TYPE_RESERVED\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "navigation-timing.idl", .source_line = 73, .structural_status = .integrated },
        .{ .id = "PerformanceNavigation/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":\"object\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "navigation-timing.idl", .source_line = 76, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/performance-timeline/Performance.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};
