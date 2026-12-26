// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr.idl:110
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRReferenceSpace",
    .name = "XRReferenceSpace",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr.idl",
    .source_line = 110,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "XRSpace",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRReferenceSpace/attribute/onreset/165a1576031aa95e5b721986", .name = "onreset", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onreset\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 113, .structural_status = .integrated },
        structural.Member{ .id = "XRReferenceSpace/operation/getOffsetReferenceSpace/4fce499969d456fed794802d", .name = "getOffsetReferenceSpace", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getOffsetReferenceSpace\",\"static\":false,\"special\":[],\"type\":\"XRReferenceSpace\",\"returnType\":\"XRReferenceSpace\",\"arguments\":[{\"type\":\"XRRigidTransform\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRReferenceSpace", .kind = .interface, .native_kind = .reference, .idl = "XRReferenceSpace", .name = "XRReferenceSpace", .nullable = false }, .return_type = .{ .id = "webref/interface/XRReferenceSpace", .kind = .interface, .native_kind = .reference, .idl = "XRReferenceSpace", .name = "XRReferenceSpace", .nullable = false }, .arguments = &.{ .{ .name = "originOffset", .type = .{ .id = "webref/interface/XRRigidTransform", .kind = .interface, .native_kind = .reference, .idl = "XRRigidTransform", .name = "XRRigidTransform", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webxr.idl", .source_line = 111, .structural_status = .integrated }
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
