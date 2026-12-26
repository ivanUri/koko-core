// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr.idl:150
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRRigidTransform",
    .name = "XRRigidTransform",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr.idl",
    .source_line = 150,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRRigidTransform/attribute/inverse/52a5f1a67c84a798e6767a7b", .name = "inverse", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"inverse\",\"static\":false,\"special\":[],\"type\":\"XRRigidTransform\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRRigidTransform", .kind = .interface, .native_kind = .reference, .idl = "XRRigidTransform", .name = "XRRigidTransform", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 155, .structural_status = .integrated },
        structural.Member{ .id = "XRRigidTransform/attribute/matrix/0559ff79ad40374ee7e70d95", .name = "matrix", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"matrix\",\"static\":false,\"special\":[],\"type\":\"Float32Array\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/Float32Array", .kind = .builtin, .native_kind = .reference, .idl = "Float32Array", .name = "Float32Array", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 154, .structural_status = .integrated },
        structural.Member{ .id = "XRRigidTransform/attribute/orientation/fbfe586987edffb89e7ba803", .name = "orientation", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"orientation\",\"static\":false,\"special\":[],\"type\":\"DOMPointReadOnly\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMPointReadOnly", .kind = .interface, .native_kind = .reference, .idl = "DOMPointReadOnly", .name = "DOMPointReadOnly", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 153, .structural_status = .integrated },
        structural.Member{ .id = "XRRigidTransform/attribute/position/16d02de1c877749a550ed03d", .name = "position", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"position\",\"static\":false,\"special\":[],\"type\":\"DOMPointReadOnly\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMPointReadOnly", .kind = .interface, .native_kind = .reference, .idl = "DOMPointReadOnly", .name = "DOMPointReadOnly", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 152, .structural_status = .integrated },
        structural.Member{ .id = "XRRigidTransform/constructor/constructor/06bc5348fe2019e0cd070830", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMPointInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]},{\"type\":\"DOMPointInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "position", .type = .{ .id = "webref/dictionary/DOMPointInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DOMPointInit", .name = "DOMPointInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" }, .{ .name = "orientation", .type = .{ .id = "webref/dictionary/DOMPointInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DOMPointInit", .name = "DOMPointInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webxr.idl", .source_line = 151, .structural_status = .integrated }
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
