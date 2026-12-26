// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webgpu.idl:646
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/GPUCompilationInfo",
    .name = "GPUCompilationInfo",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webgpu.idl",
    .source_line = 646,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "GPUCompilationInfo/attribute/messages/44cca6acfe61532dc62866d7", .name = "messages", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"messages\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<GPUCompilationMessage>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{.{ .id = "webref/interface/GPUCompilationMessage", .kind = .interface, .native_kind = .reference, .idl = "GPUCompilationMessage", .name = "GPUCompilationMessage", .nullable = false }} }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webgpu.idl", .source_line = 647, .structural_status = .integrated }},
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
