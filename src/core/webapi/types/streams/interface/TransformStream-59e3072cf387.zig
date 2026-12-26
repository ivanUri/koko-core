// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: streams.idl:168
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/TransformStream",
    .name = "TransformStream",
    .kind = .interface,
    .specification = "STREAMS",
    .source_file = "streams.idl",
    .source_line = 168,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "*" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "TransformStream/attribute/readable/54969fa8e6f1ce896536efe6", .name = "readable", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"readable\",\"static\":false,\"special\":[],\"type\":\"ReadableStream\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/ReadableStream", .kind = .interface, .native_kind = .reference, .idl = "ReadableStream", .name = "ReadableStream", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 173, .structural_status = .integrated },
        structural.Member{ .id = "TransformStream/attribute/writable/4f9a455f8dc227a3ca399d7e", .name = "writable", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"writable\",\"static\":false,\"special\":[],\"type\":\"WritableStream\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/WritableStream", .kind = .interface, .native_kind = .reference, .idl = "WritableStream", .name = "WritableStream", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 174, .structural_status = .integrated },
        structural.Member{ .id = "TransformStream/constructor/constructor/77bb9f89c41b49b83d79c4c4", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"object\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"QueuingStrategy\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]},{\"type\":\"QueuingStrategy\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "transformer", .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "writableStrategy", .type = .{ .id = "webref/dictionary/QueuingStrategy", .kind = .dictionary, .native_kind = .dictionary, .idl = "QueuingStrategy", .name = "QueuingStrategy", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" }, .{ .name = "readableStrategy", .type = .{ .id = "webref/dictionary/QueuingStrategy", .kind = .dictionary, .native_kind = .dictionary, .idl = "QueuingStrategy", .name = "QueuingStrategy", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "streams.idl", .source_line = 169, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/streams/TransformStream.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
