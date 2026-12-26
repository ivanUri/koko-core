// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:129
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/GPUAdapter",
    .name = "GPUAdapter",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 129,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "GPUAdapter/attribute/features/b6eccb29fe52308725eb8dc1", .name = "features", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"features\",\"static\":false,\"special\":[],\"type\":\"GPUSupportedFeatures\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/GPUSupportedFeatures", .kind = .interface, .native_kind = .reference, .idl = "GPUSupportedFeatures", .name = "GPUSupportedFeatures", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 130, .structural_status = .integrated },
        structural.Member{ .id = "GPUAdapter/attribute/info/0d0ee6d4cd7ee31068012ce8", .name = "info", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"info\",\"static\":false,\"special\":[],\"type\":\"GPUAdapterInfo\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/GPUAdapterInfo", .kind = .interface, .native_kind = .reference, .idl = "GPUAdapterInfo", .name = "GPUAdapterInfo", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 132, .structural_status = .integrated },
        structural.Member{ .id = "GPUAdapter/attribute/limits/ba116d0974a7371063a5ec67", .name = "limits", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"limits\",\"static\":false,\"special\":[],\"type\":\"GPUSupportedLimits\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/GPUSupportedLimits", .kind = .interface, .native_kind = .reference, .idl = "GPUSupportedLimits", .name = "GPUSupportedLimits", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 131, .structural_status = .integrated },
        structural.Member{ .id = "GPUAdapter/operation/requestDevice/70d2f1d44a0995a361686579", .name = "requestDevice", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"requestDevice\",\"static\":false,\"special\":[],\"type\":\"Promise<GPUDevice>\",\"returnType\":\"Promise<GPUDevice>\",\"arguments\":[{\"type\":\"GPUDeviceDescriptor\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/GPUDevice", .kind = .interface, .native_kind = .reference, .idl = "GPUDevice", .name = "GPUDevice", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/GPUDevice", .kind = .interface, .native_kind = .reference, .idl = "GPUDevice", .name = "GPUDevice", .nullable = false } } }, .arguments = &.{ .{ .name = "descriptor", .type = .{ .id = "webref/dictionary/GPUDeviceDescriptor", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUDeviceDescriptor", .name = "GPUDeviceDescriptor", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webgpu.idl", .source_line = 134, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/html/navigator_extras.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
