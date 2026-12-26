// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:1101
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GPURenderPassColorAttachment",
    .name = "GPURenderPassColorAttachment",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 1101,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/GPURenderPassColorAttachment/dictionary-member/clearValue/2594143e893d79e576a577fc", .name = "clearValue", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"clearValue\",\"static\":false,\"special\":[],\"type\":\"GPUColor\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "GPUColor", .name = "GPUColor", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1106, .structural_status = .integrated },
        .{ .id = "dictionary/GPURenderPassColorAttachment/dictionary-member/depthSlice/6cb4ecefcfca15e4f7d12581", .name = "depthSlice", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"depthSlice\",\"static\":false,\"special\":[],\"type\":\"GPUIntegerCoordinate\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "GPUIntegerCoordinate", .name = "GPUIntegerCoordinate", .nullable = false, .target = .{ .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1103, .structural_status = .integrated },
        .{ .id = "dictionary/GPURenderPassColorAttachment/dictionary-member/loadOp/da64a48386ea9fbc943dfc6f", .name = "loadOp", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"loadOp\",\"static\":false,\"special\":[],\"type\":\"GPULoadOp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .enum, .native_kind = .enum, .idl = "GPULoadOp", .name = "GPULoadOp", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1107, .structural_status = .integrated },
        .{ .id = "dictionary/GPURenderPassColorAttachment/dictionary-member/storeOp/db8df49d8b655938e11ff866", .name = "storeOp", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"storeOp\",\"static\":false,\"special\":[],\"type\":\"GPUStoreOp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .enum, .native_kind = .enum, .idl = "GPUStoreOp", .name = "GPUStoreOp", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1108, .structural_status = .integrated },
        .{ .id = "dictionary/GPURenderPassColorAttachment/operation/anonymous/16c57bd3b6a2fa60dc0b0e9d", .name = "", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(GPUTexture or GPUTextureView)\",\"returnType\":\"(GPUTexture or GPUTextureView)\",\"arguments\":[{\"type\":\"GPUTexture or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "GPUTexture", .name = "GPUTexture", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "GPUTextureView", .name = "GPUTextureView", .nullable = false } } }, .return_type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "GPUTexture", .name = "GPUTexture", .nullable = false }, .{ .kind = .interface, .native_kind = .reference, .idl = "GPUTextureView", .name = "GPUTextureView", .nullable = false } } }, .arguments = &.{ .{ .name = "GPUTextureView", .type = .{ .kind = .external, .native_kind = .reference, .idl = "GPUTexture or", .name = "GPUTexture or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webgpu.idl", .source_line = 1104, .structural_status = .integrated },
        .{ .id = "dictionary/GPURenderPassColorAttachment/operation/required/b9493039f5bcae6c1d79c1da", .name = "required", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"required\",\"static\":false,\"special\":[],\"type\":\"\",\"returnType\":\"\",\"arguments\":[{\"type\":\"GPUTexture or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "GPUTextureView", .type = .{ .kind = .external, .native_kind = .reference, .idl = "GPUTexture or", .name = "GPUTexture or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webgpu.idl", .source_line = 1102, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
