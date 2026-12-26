// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/base/navigator_extras.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "GPUAdapter";
pub const definition_id = "webref/interface/GPUAdapter";
pub const missing_members = &.{
    structural.Member{ .id = "GPUAdapter/attribute/features/b6eccb29fe52308725eb8dc1", .name = "features", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"features\",\"static\":false,\"special\":[],\"type\":\"GPUSupportedFeatures\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "GPUSupportedFeatures" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webgpu.idl", .source_line = 130, .structural_status = .integrated },
    structural.Member{ .id = "GPUAdapter/attribute/info/0d0ee6d4cd7ee31068012ce8", .name = "info", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"info\",\"static\":false,\"special\":[],\"type\":\"GPUAdapterInfo\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "GPUAdapterInfo" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webgpu.idl", .source_line = 132, .structural_status = .integrated },
    structural.Member{ .id = "GPUAdapter/attribute/limits/ba116d0974a7371063a5ec67", .name = "limits", .kind = .unknown, .signature = "{\"kind\":\"attribute\",\"name\":\"limits\",\"static\":false,\"special\":[],\"type\":\"GPUSupportedLimits\",\"returnType\":null,\"arguments\":[]}", .type = .{ .kind = .unknown, .idl = "GPUSupportedLimits" }, .return_type = .{ .kind = .unknown, .idl = "" }, .source_file = "webgpu.idl", .source_line = 131, .structural_status = .integrated },
    structural.Member{ .id = "GPUAdapter/operation/requestDevice/70d2f1d44a0995a361686579", .name = "requestDevice", .kind = .unknown, .signature = "{\"kind\":\"operation\",\"name\":\"requestDevice\",\"static\":false,\"special\":[],\"type\":\"Promise<GPUDevice>\",\"returnType\":\"Promise<GPUDevice>\",\"arguments\":[{\"type\":\"GPUDeviceDescriptor\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .type = .{ .kind = .unknown, .idl = "Promise<GPUDevice>" }, .return_type = .{ .kind = .unknown, .idl = "Promise<GPUDevice>" }, .source_file = "webgpu.idl", .source_line = 134, .structural_status = .integrated },
};
