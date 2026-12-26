// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:1235
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/GPUCanvasContext",
    .name = "GPUCanvasContext",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 1235,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "GPUCanvasContext/attribute/canvas/79b330a2ad21da8ced290f28", .name = "canvas", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"canvas\",\"static\":false,\"special\":[],\"type\":\"(HTMLCanvasElement or OffscreenCanvas)\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "union/65bf86f632fae8ecedc50101", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/HTMLCanvasElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLCanvasElement", .name = "HTMLCanvasElement", .nullable = false }, .{ .id = "webref/interface/OffscreenCanvas", .kind = .interface, .native_kind = .reference, .idl = "OffscreenCanvas", .name = "OffscreenCanvas", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1236, .structural_status = .integrated },
        structural.Member{ .id = "GPUCanvasContext/operation/configure/8f9501f59b09676ec4e3da46", .name = "configure", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"configure\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"GPUCanvasConfiguration\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "configuration", .type = .{ .id = "webref/dictionary/GPUCanvasConfiguration", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUCanvasConfiguration", .name = "GPUCanvasConfiguration", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webgpu.idl", .source_line = 1238, .structural_status = .integrated },
        structural.Member{ .id = "GPUCanvasContext/operation/getConfiguration/955ea41ecd21793021a4bbb3", .name = "getConfiguration", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getConfiguration\",\"static\":false,\"special\":[],\"type\":\"GPUCanvasConfiguration?\",\"returnType\":\"GPUCanvasConfiguration?\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/GPUCanvasConfiguration", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUCanvasConfiguration", .name = "GPUCanvasConfiguration", .nullable = true }, .return_type = .{ .id = "webref/dictionary/GPUCanvasConfiguration", .kind = .dictionary, .native_kind = .dictionary, .idl = "GPUCanvasConfiguration", .name = "GPUCanvasConfiguration", .nullable = true }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1241, .structural_status = .integrated },
        structural.Member{ .id = "GPUCanvasContext/operation/getCurrentTexture/3a755f3d0f3e5cffa97da97b", .name = "getCurrentTexture", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getCurrentTexture\",\"static\":false,\"special\":[],\"type\":\"GPUTexture\",\"returnType\":\"GPUTexture\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/GPUTexture", .kind = .interface, .native_kind = .reference, .idl = "GPUTexture", .name = "GPUTexture", .nullable = false }, .return_type = .{ .id = "webref/interface/GPUTexture", .kind = .interface, .native_kind = .reference, .idl = "GPUTexture", .name = "GPUTexture", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1242, .structural_status = .integrated },
        structural.Member{ .id = "GPUCanvasContext/operation/unconfigure/4a6ab6c2169a78ef6ed47c07", .name = "unconfigure", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"unconfigure\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 1239, .structural_status = .integrated }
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
