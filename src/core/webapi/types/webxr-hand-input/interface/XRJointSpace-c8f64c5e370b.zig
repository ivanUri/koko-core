// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-hand-input.idl:65
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRJointSpace",
    .name = "XRJointSpace",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr-hand-input.idl",
    .source_line = 65,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "XRSpace",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "XRJointSpace/attribute/jointName/66404621d80a259ea55a2498", .name = "jointName", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"jointName\",\"static\":false,\"special\":[],\"type\":\"XRHandJoint\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/XRHandJoint", .kind = .@"enum", .native_kind = .@"enum", .idl = "XRHandJoint", .name = "XRHandJoint", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-hand-input.idl", .source_line = 66, .structural_status = .integrated }},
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
