// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/base/navigator_extras.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "GPU";
pub const definition_id = "webref/interface/GPU";
pub const missing_members = &.{
    structural.Member{ .id = "GPU/attribute/wgslLanguageFeatures/9f39e359b7deaed4607df5f3", .name = "wgslLanguageFeatures", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"wgslLanguageFeatures\",\"static\":false,\"special\":[],\"type\":\"WGSLLanguageFeatures\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "WGSLLanguageFeatures" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webgpu.idl", .source_line = 113, .structural_status = .integrated },
    structural.Member{ .id = "GPU/operation/getPreferredCanvasFormat/2834b4bdf8529fd2eb589de3", .name = "getPreferredCanvasFormat", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"getPreferredCanvasFormat\",\"static\":false,\"special\":[],\"type\":\"GPUTextureFormat\",\"returnType\":\"GPUTextureFormat\",\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "GPUTextureFormat" }, .return_type = .{ .kind = .unknown, .idl = "GPUTextureFormat" }, .source_file = "webgpu.idl", .source_line = 112, .structural_status = .integrated },
    structural.Member{ .id = "GPU/operation/requestAdapter/82168c81e0add3a5b34ab8ee", .name = "requestAdapter", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"requestAdapter\",\"static\":false,\"special\":[],\"type\":\"Promise<GPUAdapter?>\",\"returnType\":\"Promise<GPUAdapter?>\",\"arguments\":[{\"type\":\"GPURequestAdapterOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Promise<GPUAdapter?>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<GPUAdapter?>" }, .source_file = "webgpu.idl", .source_line = 111, .structural_status = .integrated },
};
