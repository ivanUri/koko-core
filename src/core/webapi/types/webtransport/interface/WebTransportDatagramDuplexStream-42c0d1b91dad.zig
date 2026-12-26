// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webtransport.idl:13
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WebTransportDatagramDuplexStream",
    .name = "WebTransportDatagramDuplexStream",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webtransport.idl",
    .source_line = 13,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WebTransportDatagramDuplexStream/attribute/incomingMaxAge/ffaae11363ca6d71a0f6d7f1", .name = "incomingMaxAge", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"incomingMaxAge\",\"static\":false,\"special\":[],\"type\":\"unrestricted double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "WebTransportDatagramDuplexStream/attribute/incomingMaxBufferedDatagrams/5370006b3a25f6c37e20ce1b", .name = "incomingMaxBufferedDatagrams", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"incomingMaxBufferedDatagrams\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "WebTransportDatagramDuplexStream/attribute/maxDatagramSize/921c0bfeeb12ab75ab3ca69d", .name = "maxDatagramSize", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"maxDatagramSize\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 18, .structural_status = .integrated },
        structural.Member{ .id = "WebTransportDatagramDuplexStream/attribute/outgoingMaxAge/691466980c7528dcc77260ed", .name = "outgoingMaxAge", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"outgoingMaxAge\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "WebTransportDatagramDuplexStream/attribute/outgoingMaxBufferedDatagrams/da852d60755094fb4c846272", .name = "outgoingMaxBufferedDatagrams", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"outgoingMaxBufferedDatagrams\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 22, .structural_status = .integrated },
        structural.Member{ .id = "WebTransportDatagramDuplexStream/attribute/readable/54969fa8e6f1ce896536efe6", .name = "readable", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"readable\",\"static\":false,\"special\":[],\"type\":\"ReadableStream\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/ReadableStream", .kind = .interface, .native_kind = .reference, .idl = "ReadableStream", .name = "ReadableStream", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webtransport.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "WebTransportDatagramDuplexStream/operation/createWritable/02534a335fae4c9ebdbad0b8", .name = "createWritable", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"createWritable\",\"static\":false,\"special\":[],\"type\":\"WebTransportDatagramsWritable\",\"returnType\":\"WebTransportDatagramsWritable\",\"arguments\":[{\"type\":\"WebTransportSendOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/WebTransportDatagramsWritable", .kind = .interface, .native_kind = .reference, .idl = "WebTransportDatagramsWritable", .name = "WebTransportDatagramsWritable", .nullable = false }, .return_type = .{ .id = "webref/interface/WebTransportDatagramsWritable", .kind = .interface, .native_kind = .reference, .idl = "WebTransportDatagramsWritable", .name = "WebTransportDatagramsWritable", .nullable = false }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/WebTransportSendOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "WebTransportSendOptions", .name = "WebTransportSendOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webtransport.idl", .source_line = 14, .structural_status = .integrated }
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
