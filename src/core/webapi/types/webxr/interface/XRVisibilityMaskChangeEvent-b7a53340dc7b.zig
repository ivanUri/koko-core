// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr.idl:294
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRVisibilityMaskChangeEvent",
    .name = "XRVisibilityMaskChangeEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr.idl",
    .source_line = 294,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRVisibilityMaskChangeEvent/attribute/eye/9c35946bd2bd31b5bd2355a8", .name = "eye", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"eye\",\"static\":false,\"special\":[],\"type\":\"XREye\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/XREye", .kind = .enum, .native_kind = .enum, .idl = "XREye", .name = "XREye", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 297, .structural_status = .integrated },
        structural.Member{ .id = "XRVisibilityMaskChangeEvent/attribute/index/e19c095f1639521b204fdfe9", .name = "index", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"index\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 298, .structural_status = .integrated },
        structural.Member{ .id = "XRVisibilityMaskChangeEvent/attribute/indices/794d37e04cc83eca3a4a9f23", .name = "indices", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"indices\",\"static\":false,\"special\":[],\"type\":\"Uint32Array\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/Uint32Array", .kind = .builtin, .native_kind = .reference, .idl = "Uint32Array", .name = "Uint32Array", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 300, .structural_status = .integrated },
        structural.Member{ .id = "XRVisibilityMaskChangeEvent/attribute/session/32fe383d96767606bbe65301", .name = "session", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"session\",\"static\":false,\"special\":[],\"type\":\"XRSession\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRSession", .kind = .interface, .native_kind = .reference, .idl = "XRSession", .name = "XRSession", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 296, .structural_status = .integrated },
        structural.Member{ .id = "XRVisibilityMaskChangeEvent/attribute/vertices/ac3af6a2c4e03ff66a8e64b4", .name = "vertices", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"vertices\",\"static\":false,\"special\":[],\"type\":\"Float32Array\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/Float32Array", .kind = .builtin, .native_kind = .reference, .idl = "Float32Array", .name = "Float32Array", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 299, .structural_status = .integrated },
        structural.Member{ .id = "XRVisibilityMaskChangeEvent/constructor/constructor/3e5e0c2b70d85621fae062a0", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"XRVisibilityMaskChangeEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/XRVisibilityMaskChangeEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "XRVisibilityMaskChangeEventInit", .name = "XRVisibilityMaskChangeEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webxr.idl", .source_line = 295, .structural_status = .integrated }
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
