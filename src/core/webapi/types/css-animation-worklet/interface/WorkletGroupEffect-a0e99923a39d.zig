// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-animation-worklet.idl:35
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WorkletGroupEffect",
    .name = "WorkletGroupEffect",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-animation-worklet.idl",
    .source_line = 35,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "AnimationWorklet" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WorkletGroupEffect/operation/getChildren/8ead738e3c6c9833b2a6701e", .name = "getChildren", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getChildren\",\"static\":false,\"special\":[],\"type\":\"sequence<WorkletAnimationEffect>\",\"returnType\":\"sequence<WorkletAnimationEffect>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/WorkletAnimationEffect", .kind = .interface, .native_kind = .reference, .idl = "WorkletAnimationEffect", .name = "WorkletAnimationEffect", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/WorkletAnimationEffect", .kind = .interface, .native_kind = .reference, .idl = "WorkletAnimationEffect", .name = "WorkletAnimationEffect", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "css-animation-worklet.idl", .source_line = 36, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
