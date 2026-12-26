// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:110
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/GPU",
    .name = "GPU",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 110,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "GPU/attribute/wgslLanguageFeatures/9f39e359b7deaed4607df5f3", .name = "wgslLanguageFeatures", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"wgslLanguageFeatures\",\"static\":false,\"special\":[],\"type\":\"WGSLLanguageFeatures\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/WGSLLanguageFeatures", .kind = .interface, .native_kind = .reference, .idl = "WGSLLanguageFeatures", .name = "WGSLLanguageFeatures", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 113, .structural_status = .integrated },
        structural.Member{ .id = "GPU/operation/getPreferredCanvasFormat/2834b4bdf8529fd2eb589de3", .name = "getPreferredCanvasFormat", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getPreferredCanvasFormat\",\"static\":false,\"special\":[],\"type\":\"GPUTextureFormat\",\"returnType\":\"GPUTextureFormat\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GPUTextureFormat", .kind = .enum, .native_kind = .enum, .idl = "GPUTextureFormat", .name = "GPUTextureFormat", .nullable = false }, .return_type = .{ .id = "webref/enum/GPUTextureFormat", .kind = .enum, .native_kind = .enum, .idl = "GPUTextureFormat", .name = "GPUTextureFormat", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 112, .structural_status = .integrated },
        structural.Member{ .id = "GPU/operation/requestAdapter/82168c81e0add3a5b34ab8ee", .name = "requestAdapter", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"requestAdapter\",\"static\":false,\"special\":[],\"type\":\"Promise<GPUAdapter?>\",\"returnType\":\"Promise<GPUAdapter?>\",\"arguments\":[{\"type\":\"GPURequestAdapterOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/GPUAdapter", .kind = .interface, .native_kind = .reference, .idl = "GPUAdapter", .name = "GPUAdapter", .nullable = true } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/GPUAdapter", .kind = .interface, .native_kind = .reference, .idl = "GPUAdapter", .name = "GPUAdapter", .nullable = true } } }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/GPURequestAdapterOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPURequestAdapterOptions", .name = "GPURequestAdapterOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webgpu.idl", .source_line = 111, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/html/navigator_extras.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
