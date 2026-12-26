// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-hit-test.idl:63
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRRay",
    .name = "XRRay",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr-hit-test.idl",
    .source_line = 63,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRRay/attribute/direction/03da7965c8a0bc164a62bb0d", .name = "direction", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"direction\",\"static\":false,\"special\":[],\"type\":\"DOMPointReadOnly\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMPointReadOnly", .kind = .interface, .native_kind = .reference, .idl = "DOMPointReadOnly", .name = "DOMPointReadOnly", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-hit-test.idl", .source_line = 67, .structural_status = .integrated },
        structural.Member{ .id = "XRRay/attribute/matrix/0559ff79ad40374ee7e70d95", .name = "matrix", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"matrix\",\"static\":false,\"special\":[],\"type\":\"Float32Array\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/Float32Array", .kind = .builtin, .native_kind = .reference, .idl = "Float32Array", .name = "Float32Array", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-hit-test.idl", .source_line = 68, .structural_status = .integrated },
        structural.Member{ .id = "XRRay/attribute/origin/9d7a73d5f327225eca4b0022", .name = "origin", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"origin\",\"static\":false,\"special\":[],\"type\":\"DOMPointReadOnly\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMPointReadOnly", .kind = .interface, .native_kind = .reference, .idl = "DOMPointReadOnly", .name = "DOMPointReadOnly", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-hit-test.idl", .source_line = 66, .structural_status = .integrated },
        structural.Member{ .id = "XRRay/constructor/constructor/0922f510bd92a41ccf7c678d", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMPointInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]},{\"type\":\"XRRayDirectionInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "origin", .type = .{ .id = "webref/dictionary/DOMPointInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DOMPointInit", .name = "DOMPointInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" }, .{ .name = "direction", .type = .{ .id = "webref/dictionary/XRRayDirectionInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "XRRayDirectionInit", .name = "XRRayDirectionInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webxr-hit-test.idl", .source_line = 64, .structural_status = .integrated },
        structural.Member{ .id = "XRRay/constructor/constructor/3550d6e095a5ef19a2005bc1", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"XRRigidTransform\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "transform", .type = .{ .id = "webref/interface/XRRigidTransform", .kind = .interface, .native_kind = .reference, .idl = "XRRigidTransform", .name = "XRRigidTransform", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webxr-hit-test.idl", .source_line = 65, .structural_status = .integrated }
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
