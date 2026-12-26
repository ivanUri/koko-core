// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:651
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/GPUPipelineError",
    .name = "GPUPipelineError",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 651,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "DOMException",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "GPUPipelineError/attribute/reason/89242c4d17e46cd427f27e4f", .name = "reason", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"reason\",\"static\":false,\"special\":[],\"type\":\"GPUPipelineErrorReason\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUPipelineErrorReason", .kind = .@"enum", .native_kind = .@"enum", .idl = "GPUPipelineErrorReason", .name = "GPUPipelineErrorReason", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 653, .structural_status = .integrated }, structural.Member{ .id = "GPUPipelineError/constructor/constructor/42f8d1494ee69ad12a12a4fc", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":true,\"variadic\":false,\"default\":\"\\\"\\\"\",\"extendedAttributes\":[]},{\"type\":\"GPUPipelineErrorInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "message", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = true, .variadic = false, .default_value = "\"\"", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/GPUPipelineErrorInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUPipelineErrorInit", .name = "GPUPipelineErrorInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webgpu.idl", .source_line = 652, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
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
