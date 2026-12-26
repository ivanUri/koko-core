// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: compression.idl:20
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/DecompressionStream",
    .name = "DecompressionStream",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "compression.idl",
    .source_line = 20,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "*" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "DecompressionStream/attribute/readable/54969fa8e6f1ce896536efe6", .name = "readable", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"readable\",\"static\":false,\"special\":[],\"type\":\"ReadableStream\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/ReadableStream", .kind = .interface, .native_kind = .reference, .idl = "ReadableStream", .name = "ReadableStream", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 228, .structural_status = .integrated },
        structural.Member{ .id = "DecompressionStream/attribute/writable/4f9a455f8dc227a3ca399d7e", .name = "writable", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"writable\",\"static\":false,\"special\":[],\"type\":\"WritableStream\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/WritableStream", .kind = .interface, .native_kind = .reference, .idl = "WritableStream", .name = "WritableStream", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 229, .structural_status = .integrated },
        structural.Member{ .id = "DecompressionStream/constructor/constructor/946abd4ba89d1ff61cdb13e7", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"CompressionFormat\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "format", .type = .{ .id = "webref/enum/CompressionFormat", .kind = .enum, .native_kind = .enum, .idl = "CompressionFormat", .name = "CompressionFormat", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "compression.idl", .source_line = 21, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/streams/DecompressionStream.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
