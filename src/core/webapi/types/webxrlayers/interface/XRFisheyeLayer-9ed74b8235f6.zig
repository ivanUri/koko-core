// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxrlayers.idl:88
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRFisheyeLayer",
    .name = "XRFisheyeLayer",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxrlayers.idl",
    .source_line = 88,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "XRCompositionLayer",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRFisheyeLayer/attribute/onredraw/3d6cdb8fe8b6a292f86e98bb", .name = "onredraw", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onredraw\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 95, .structural_status = .integrated },
        structural.Member{ .id = "XRFisheyeLayer/attribute/space/5c6c4827625ec0c35f394e6e", .name = "space", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"space\",\"static\":false,\"special\":[],\"type\":\"XRSpace\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRSpace", .kind = .interface, .native_kind = .reference, .idl = "XRSpace", .name = "XRSpace", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 89, .structural_status = .integrated },
        structural.Member{ .id = "XRFisheyeLayer/attribute/transform/05bf2a5452f392172482af63", .name = "transform", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"transform\",\"static\":false,\"special\":[],\"type\":\"XRRigidTransform\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRRigidTransform", .kind = .interface, .native_kind = .reference, .idl = "XRRigidTransform", .name = "XRRigidTransform", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 90, .structural_status = .integrated },
        structural.Member{ .id = "XRFisheyeLayer/attribute/visibleFieldOfView/54ab8c20c82a23cbab056290", .name = "visibleFieldOfView", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"visibleFieldOfView\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 92, .structural_status = .integrated }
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
