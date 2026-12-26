// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-hand-input.idl:57
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRHand",
    .name = "XRHand",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr-hand-input.idl",
    .source_line = 57,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRHand/attribute/size/54b5406c4027ceb7c1acdec8", .name = "size", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"size\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-hand-input.idl", .source_line = 60, .structural_status = .integrated },
        structural.Member{ .id = "XRHand/iterable/anonymous/6ec87e18cdf70949d18b7f22", .name = "iterable", .kind = .iterable, .signature = "{\"kind\":\"iterable\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"XRHandJoint,XRJointSpace\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/XRHandJoint,XRJointSpace", .kind = .external, .native_kind = .reference, .idl = "XRHandJoint,XRJointSpace", .name = "XRHandJoint,XRJointSpace", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-hand-input.idl", .source_line = 58, .structural_status = .integrated },
        structural.Member{ .id = "XRHand/operation/get/53b6b9ef537341b2cedaec3c", .name = "get", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"get\",\"static\":false,\"special\":[],\"type\":\"XRJointSpace\",\"returnType\":\"XRJointSpace\",\"arguments\":[{\"type\":\"XRHandJoint\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRJointSpace", .kind = .interface, .native_kind = .reference, .idl = "XRJointSpace", .name = "XRJointSpace", .nullable = false }, .return_type = .{ .id = "webref/interface/XRJointSpace", .kind = .interface, .native_kind = .reference, .idl = "XRJointSpace", .name = "XRJointSpace", .nullable = false }, .arguments = &.{ .{ .name = "key", .type = .{ .id = "webref/enum/XRHandJoint", .kind = .enum, .native_kind = .enum, .idl = "XRHandJoint", .name = "XRHandJoint", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webxr-hand-input.idl", .source_line = 61, .structural_status = .integrated }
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
