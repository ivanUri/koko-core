// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: resize-observer.idl:34
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ResizeObserverSize",
    .name = "ResizeObserverSize",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "resize-observer.idl",
    .source_line = 34,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ResizeObserverSize/attribute/blockSize/14663e17188439de90d43190", .name = "blockSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"blockSize\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "resize-observer.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "ResizeObserverSize/attribute/inlineSize/c7161f2a3436cdef7f9d0b9f", .name = "inlineSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"inlineSize\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "resize-observer.idl", .source_line = 35, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/resize-observer/ResizeObserver.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
