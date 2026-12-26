// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr.idl:184
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRInputSource",
    .name = "XRInputSource",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr.idl",
    .source_line = 184,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRInputSource/attribute/gamepad/b4cabf379f3a4916e5bf1082", .name = "gamepad", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"gamepad\",\"static\":false,\"special\":[],\"type\":\"Gamepad?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Gamepad", .kind = .interface, .native_kind = .reference, .idl = "Gamepad", .name = "Gamepad", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-gamepads-module.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "XRInputSource/attribute/gripSpace/335c3286361c86d4a78a2c32", .name = "gripSpace", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"gripSpace\",\"static\":false,\"special\":[],\"type\":\"XRSpace?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRSpace", .kind = .interface, .native_kind = .reference, .idl = "XRSpace", .name = "XRSpace", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 188, .structural_status = .integrated },
        structural.Member{ .id = "XRInputSource/attribute/hand/ff7dd98b2bfa32495af43f1b", .name = "hand", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"hand\",\"static\":false,\"special\":[],\"type\":\"XRHand?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRHand", .kind = .interface, .native_kind = .reference, .idl = "XRHand", .name = "XRHand", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-hand-input.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "XRInputSource/attribute/handedness/3110a225e34d3ee522b0030b", .name = "handedness", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"handedness\",\"static\":false,\"special\":[],\"type\":\"XRHandedness\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/XRHandedness", .kind = .enum, .native_kind = .enum, .idl = "XRHandedness", .name = "XRHandedness", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 185, .structural_status = .integrated },
        structural.Member{ .id = "XRInputSource/attribute/profiles/bb5cd3e147dc06d833a437bc", .name = "profiles", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"profiles\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 189, .structural_status = .integrated },
        structural.Member{ .id = "XRInputSource/attribute/skipRendering/eab99f947919a1129cbfc2a2", .name = "skipRendering", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"skipRendering\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 190, .structural_status = .integrated },
        structural.Member{ .id = "XRInputSource/attribute/targetRayMode/316ed77230f46be5901f08b2", .name = "targetRayMode", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"targetRayMode\",\"static\":false,\"special\":[],\"type\":\"XRTargetRayMode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/XRTargetRayMode", .kind = .enum, .native_kind = .enum, .idl = "XRTargetRayMode", .name = "XRTargetRayMode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 186, .structural_status = .integrated },
        structural.Member{ .id = "XRInputSource/attribute/targetRaySpace/85332034030fe88fb1872b9b", .name = "targetRaySpace", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"targetRaySpace\",\"static\":false,\"special\":[],\"type\":\"XRSpace\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRSpace", .kind = .interface, .native_kind = .reference, .idl = "XRSpace", .name = "XRSpace", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 187, .structural_status = .integrated }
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
