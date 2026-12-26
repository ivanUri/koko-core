// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: xhr.idl:87
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ProgressEvent",
    .name = "ProgressEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "xhr.idl",
    .source_line = 87,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ProgressEvent/attribute/lengthComputable/66d0dc65e14f15814a049c41", .name = "lengthComputable", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"lengthComputable\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "xhr.idl", .source_line = 90, .structural_status = .integrated },
        structural.Member{ .id = "ProgressEvent/attribute/loaded/4144170676c5aa7f3fb9163c", .name = "loaded", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"loaded\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "xhr.idl", .source_line = 91, .structural_status = .integrated },
        structural.Member{ .id = "ProgressEvent/attribute/total/b8cc601def432b08b2e3f7f2", .name = "total", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"total\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "xhr.idl", .source_line = 92, .structural_status = .integrated },
        structural.Member{ .id = "ProgressEvent/constructor/constructor/8e5975885baf7fd12d18dd4c", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"ProgressEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/ProgressEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "ProgressEventInit", .name = "ProgressEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "xhr.idl", .source_line = 88, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/event/ProgressEvent.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
