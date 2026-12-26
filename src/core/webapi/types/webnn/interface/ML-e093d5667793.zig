// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:24
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ML",
    .name = "ML",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 24,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ML/operation/createContext/3ff54fa0d5b04bdfb223b7c3", .name = "createContext", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"createContext\",\"static\":false,\"special\":[],\"type\":\"Promise<MLContext>\",\"returnType\":\"Promise<MLContext>\",\"arguments\":[{\"type\":\"GPUDevice\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/MLContext", .kind = .interface, .native_kind = .reference, .idl = "MLContext", .name = "MLContext", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/MLContext", .kind = .interface, .native_kind = .reference, .idl = "MLContext", .name = "MLContext", .nullable = false } } }, .arguments = &.{ .{ .name = "gpuDevice", .type = .{ .id = "webref/interface/GPUDevice", .kind = .interface, .native_kind = .reference, .idl = "GPUDevice", .name = "GPUDevice", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webnn.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "ML/operation/createContext/ed29a9b6841f67daf600de5d", .name = "createContext", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"createContext\",\"static\":false,\"special\":[],\"type\":\"Promise<MLContext>\",\"returnType\":\"Promise<MLContext>\",\"arguments\":[{\"type\":\"MLContextOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/MLContext", .kind = .interface, .native_kind = .reference, .idl = "MLContext", .name = "MLContext", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/MLContext", .kind = .interface, .native_kind = .reference, .idl = "MLContext", .name = "MLContext", .nullable = false } } }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/MLContextOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "MLContextOptions", .name = "MLContextOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webnn.idl", .source_line = 25, .structural_status = .integrated }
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
