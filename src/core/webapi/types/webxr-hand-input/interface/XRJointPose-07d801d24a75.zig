// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-hand-input.idl:77
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRJointPose",
    .name = "XRJointPose",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr-hand-input.idl",
    .source_line = 77,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "XRPose",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "XRJointPose/attribute/radius/0f9fa2a6c421db783090df76", .name = "radius", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"radius\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-hand-input.idl", .source_line = 78, .structural_status = .integrated }},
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
