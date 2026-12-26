// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: media-source.idl:93
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/BufferedChangeEvent",
    .name = "BufferedChangeEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "media-source.idl",
    .source_line = 93,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "BufferedChangeEvent/attribute/addedRanges/c800f9d4d85ec2e362b0e25b", .name = "addedRanges", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"addedRanges\",\"static\":false,\"special\":[],\"type\":\"TimeRanges\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/TimeRanges", .kind = .interface, .native_kind = .reference, .idl = "TimeRanges", .name = "TimeRanges", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-source.idl", .source_line = 96, .structural_status = .integrated },
        structural.Member{ .id = "BufferedChangeEvent/attribute/removedRanges/be852d983213f676bd552caa", .name = "removedRanges", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"removedRanges\",\"static\":false,\"special\":[],\"type\":\"TimeRanges\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/TimeRanges", .kind = .interface, .native_kind = .reference, .idl = "TimeRanges", .name = "TimeRanges", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-source.idl", .source_line = 97, .structural_status = .integrated },
        structural.Member{ .id = "BufferedChangeEvent/constructor/constructor/bf1f6595cf7bc6a7f1261d80", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"BufferedChangeEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/BufferedChangeEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "BufferedChangeEventInit", .name = "BufferedChangeEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "media-source.idl", .source_line = 94, .structural_status = .integrated }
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
