// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:1310
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/GPUUncapturedErrorEvent",
    .name = "GPUUncapturedErrorEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 1310,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "GPUUncapturedErrorEvent/attribute/error/6981e73d8dbc424f29ce80fc", .name = "error", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"error\",\"static\":false,\"special\":[],\"type\":\"GPUError\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/GPUError", .kind = .interface, .native_kind = .reference, .idl = "GPUError", .name = "GPUError", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1315, .structural_status = .integrated },
        structural.Member{ .id = "GPUUncapturedErrorEvent/constructor/constructor/09342b6392757e147128051d", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"GPUUncapturedErrorEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "gpuUncapturedErrorEventInitDict", .type = .{ .id = "webref/dictionary/GPUUncapturedErrorEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUUncapturedErrorEventInit", .name = "GPUUncapturedErrorEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webgpu.idl", .source_line = 1311, .structural_status = .integrated }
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
