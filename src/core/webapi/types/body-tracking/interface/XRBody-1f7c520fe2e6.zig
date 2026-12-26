// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: body-tracking.idl:97
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRBody",
    .name = "XRBody",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "body-tracking.idl",
    .source_line = 97,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "XRBody/attribute/size/54b5406c4027ceb7c1acdec8", .name = "size", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"size\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "body-tracking.idl", .source_line = 100, .structural_status = .integrated },
        .{ .id = "XRBody/iterable/anonymous/6ec87e18cdf70949d18b7f22", .name = "", .kind = .iterable, .signature = "{\"kind\":\"iterable\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"XRBodyJoint,XRBodySpace\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .external, .native_kind = .reference, .idl = "XRBodyJoint,XRBodySpace", .name = "XRBodyJoint,XRBodySpace", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "body-tracking.idl", .source_line = 98, .structural_status = .integrated },
        .{ .id = "XRBody/operation/get/f5846b6edbd663fb7965e726", .name = "get", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"get\",\"static\":false,\"special\":[],\"type\":\"XRBodySpace\",\"returnType\":\"XRBodySpace\",\"arguments\":[{\"type\":\"XRBodyJoint\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "XRBodySpace", .name = "XRBodySpace", .nullable = false }, .return_type = .{ .kind = .interface, .native_kind = .reference, .idl = "XRBodySpace", .name = "XRBodySpace", .nullable = false }, .arguments = &.{ .{ .name = "key", .type = .{ .kind = .enum, .native_kind = .enum, .idl = "XRBodyJoint", .name = "XRBodyJoint", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "body-tracking.idl", .source_line = 101, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
