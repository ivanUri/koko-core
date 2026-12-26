// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webtransport.idl:169
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WebTransportError",
    .name = "WebTransportError",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webtransport.idl",
    .source_line = 169,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "DOMException",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WebTransportError/attribute/source/7b0acc7872f99d5c18a4a47b", .name = "source", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"source\",\"static\":false,\"special\":[],\"type\":\"WebTransportErrorSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/WebTransportErrorSource", .kind = .enum, .native_kind = .enum, .idl = "WebTransportErrorSource", .name = "WebTransportErrorSource", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 172, .structural_status = .integrated },
        structural.Member{ .id = "WebTransportError/attribute/streamErrorCode/652ad54b403b8237e88c29da", .name = "streamErrorCode", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"streamErrorCode\",\"static\":false,\"special\":[],\"type\":\"unsigned long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 173, .structural_status = .integrated },
        structural.Member{ .id = "WebTransportError/constructor/constructor/c8e78a352cc25b3bfd97671d", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":true,\"variadic\":false,\"default\":\"\\\"\\\"\",\"extendedAttributes\":[]},{\"type\":\"WebTransportErrorOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "message", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = true, .variadic = false, .default_value = "\"\"", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/WebTransportErrorOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "WebTransportErrorOptions", .name = "WebTransportErrorOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webtransport.idl", .source_line = 170, .structural_status = .integrated }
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
